From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add freeformType to ensureClauses option
Date: Mon, 22 Dec 2025 19:30:57 +0000
Message-ID: <467286.rc2641004473@nixpkgs.nixlore.dev>
In-Reply-To: <467286.patch.fcdfa7b5d0bc@nixpkgs.nixlore.dev>
References: <467286@nixpkgs.nixlore.dev> <467286.patch.fcdfa7b5d0bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467286#discussion_r2641004473
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -463,12 +463,14 @@ in
>                      superuser = true;
>                      createrole = true;
>                      createdb = true;
> +                    connecion_limit = 5;

Spelling mistake: `connection_limit`, t missing.
