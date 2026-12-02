*create table services(
    code_service varchar(10),
    nom_service varchar(10),
    budget_annuel INT,
    PRIMARY KEY (code_service)
);
create table sites(
     code_site INT,
     nom_site varchar(10),
     ville varchar(10),
     adressse varchar(10),
     PRIMARY KEY (code_site)
);
 
create table categories(
    id_categorie INT,
    libelle varchar(10),
    duree_amortissement_ans INT,
    PRIMARY KEY (id_categorie)
);
 
create table fournisseurs(
    id_fournisseur INT,
    raison_sociale varchar(10),
    contact_email varchar(10),
    telephone INT,
    delai_livraison_jours INT,
    PRIMARY KEY (id_fournisseur)
);
 
create table logiciels_installes(
    id_logiciel INT,
    nom_logiciel varchar(10),
    editeur varchar(10),
    version INT,
    type_licence varchar(10),
    PRIMARY KEY (id_logiciel)
);
 
create table equipements(
    num_serie INT,
    marque varchar(10),
    modele varchar(10),
    date_achat date,
    prix_achat_ht INT, 
    date_fin_garantie date,
    etat varchar(10),
    FOREIGN KEY (id_fournisseur) REFERENCES fournisseurs(id_fournisseur),
    FOREIGN KEY (id_categorie) REFERENCES categories(id_categorie)
);
 
create table collaborateurs(
    matricule INT primary key,
    nom varchar(10),
    prenom varchar(10),
	email varchar(10) UNIQUE,
    numero_telephone_interne INT,
    date_embauche date,
    FOREIGN KEY (code_service) REFERENCES services (code_service)
);
 
create table tickets(
    num_ticket INT,
    date_ouverture date,
    description_panne varchar(10),
    niveau_urgence varchar(10),
    statut varchar(10),
    date_cloture date,
    PRIMARY KEY (num_ticket),
    FOREIGN KEY (matricule) REFERENCES collaborateurs (matricule),
    FOREIGN KEY (num_serie) REFERENCES equipements (num_serie)
);*
 
create table installation(
    num_serie INT,
    id_logiciel INT,
    date_installation date, 
    cle_licence INT,
    PRIMARY KEY (num_serie, id_logiciel),
    FOREIGN KEY (num_serie) REFERENCES equipements (num_serie),
    FOREIGN KEY (id_logiciel) REFERENCES logiciels_installes (id_logiciel)
);

create table affectation(
    num_serie INT,
    matricule INT,
    date_attribution date,
    date_restitution date,
    commentaire_etat VARCHAR,
    PRIMARY KEY (num_serie, matricule),
     FOREIGN KEY (num_serie) REFERENCES equipements (num_serie),
    FOREIGN KEY (matricule) REFERENCES collaborateurs (matricule)
);
    