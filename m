From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flyspray: init at 1.0-rc11
Date: Thu, 11 Dec 2025 05:51:15 +0000
Message-ID: <467777.rc2609256687@nixpkgs.nixlore.dev>
In-Reply-To: <467777.rc2608579421@nixpkgs.nixlore.dev>
References: <467777@nixpkgs.nixlore.dev> <467777.rc2608579421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467777#discussion_r2609256687
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flyspray/package.nix b/pkgs/by-name/fl/flyspray/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +          all.pdo
> +          all.xml
> +        ]
> +        ++ lib.optionals withPostgreSQL [
> +          all.pdo_pgsql
> +          all.pgsql
> +        ]
> +        ++ lib.optionals withMariaDB [

Not pulling in more modules than required? If you aren’t using PostgreSQL, why do you want its dependencies?
