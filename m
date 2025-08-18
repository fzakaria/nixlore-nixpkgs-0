From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/matrix-conduit: add secretFile option
Date: Mon, 18 Aug 2025 14:15:54 +0000
Message-ID: <432008.rc2282543381@nixpkgs.nixlore.dev>
In-Reply-To: <432008.patch.72c53ee013dd@nixpkgs.nixlore.dev>
References: <432008@nixpkgs.nixlore.dev> <432008.patch.72c53ee013dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432008#discussion_r2282543381
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/conduit.nix b/nixos/modules/services/matrix/conduit.nix
> @@ -26,6 +29,22 @@ in
> [...]
>      package = lib.mkPackageOption pkgs "matrix-conduit" { };
>  
> +    secretFile = lib.mkOption {
> +      type = lib.types.nullOr lib.types.path;
> +      default = null;
> +      example = "/run/secrets/matrix-conduit.env";
> +      description = ''
> +        Path to file containing sensitive environment variables.

```suggestion
        Path to a file containing sensitive environment as described in {manpage}`systemd.exec(5).
```
