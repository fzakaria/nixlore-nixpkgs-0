From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.gendarme: init at 0.6; init encoders
Date: Thu, 29 Jan 2026 12:45:25 +0000
Message-ID: <484748.rc2741470128@nixpkgs.nixlore.dev>
In-Reply-To: <484748.patch.dc6d98080e4e@nixpkgs.nixlore.dev>
References: <484748@nixpkgs.nixlore.dev> <484748.patch.dc6d98080e4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484748#discussion_r2741470128
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -702,6 +702,18 @@ let
>  
>          gendarme = callPackage ../development/ocaml-modules/gendarme { };
>  
> +        gendarme-csv = callPackage ../development/ocaml-modules/gendarme-csv { };

might be better to put these sub packages under `../development/ocaml-modules/gendarme/csv.nix` to unclutter the directory structure a little bit
