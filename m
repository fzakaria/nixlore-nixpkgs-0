From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] orioledb: init at 17.20
Date: Sun, 03 May 2026 11:03:18 +0000
Message-ID: <513940.rc3178008070@nixpkgs.nixlore.dev>
In-Reply-To: <513940.rc3173520128@nixpkgs.nixlore.dev>
References: <513940@nixpkgs.nixlore.dev> <513940.rc3173520128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513940#discussion_r3178008070
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/wrapper.nix b/pkgs/servers/sql/postgresql/wrapper.nix
> @@ -0,0 +1,68 @@
> [...]
> +  lib,
> +  makeBinaryWrapper,
> +  postgresql,
> +}:
> +f:
> +let
> +  installedExtensions = f postgresql.pkgs;
> +  recurse = callPackage ./wrapper.nix {

Absolutely, replaced with `import`.
