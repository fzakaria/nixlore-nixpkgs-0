From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.typer: 0.21.2 -> 0.22.0 -> 0.24.0, drop typer-slim
Date: Mon, 16 Feb 2026 16:40:40 +0000
Message-ID: <491060.rc2813276655@nixpkgs.nixlore.dev>
In-Reply-To: <491060.patch.a0e9ccda213d@nixpkgs.nixlore.dev>
References: <491060@nixpkgs.nixlore.dev> <491060.patch.a0e9ccda213d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491060#discussion_r2813276655
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -519,6 +519,7 @@ mapAliases {
>    tvdb_api = throw "'tvdb_api' has been renamed to/replaced by 'tvdb-api'"; # Converted to throw 2025-10-29
>    tweedledum = throw "'tweedledum' has been removed due to lack of upstream maintenance."; # Added 2025-11-22
>    typed-ast = throw "typed-ast was removed because it went end of life in July 2023"; # added 2025-05-24
> +  typer-slim = typer; # added 2026-02-16

Please use warnAlias
