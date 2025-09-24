From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gpgme2: init at 2.0.1; gpgmepp, gpgmepy: init at 2.0.0
Date: Wed, 24 Sep 2025 15:54:24 +0000
Message-ID: <434821.rc2376277139@nixpkgs.nixlore.dev>
In-Reply-To: <434821.rc2347302679@nixpkgs.nixlore.dev>
References: <434821@nixpkgs.nixlore.dev> <434821.rc2347302679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434821#discussion_r2376277139
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpgme2/package.nix b/pkgs/by-name/gp/gpgme2/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +  pkg-config,
> +  glib,
> +  pth,
> +  libassuan,
> +  which,
> +  texinfo,
> +  buildPackages,
> +  qtbase ? null,

The package.nix for gpgme2 is based on the package.nix for gpgme, which included this line as it is here. Maybe the current gpgme maintainers can shed some light on this, @dotlambda?
