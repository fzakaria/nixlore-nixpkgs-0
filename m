From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/matrix-conduit: add secretFile option
Date: Mon, 18 Aug 2025 14:16:26 +0000
Message-ID: <432008.rc2282544702@nixpkgs.nixlore.dev>
In-Reply-To: <432008.patch.72c53ee013dd@nixpkgs.nixlore.dev>
References: <432008@nixpkgs.nixlore.dev> <432008.patch.72c53ee013dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432008#discussion_r2282544702
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/conduit.nix b/nixos/modules/services/matrix/conduit.nix
> @@ -26,6 +29,22 @@ in
> [...]
> +      default = null;
> +      example = "/run/secrets/matrix-conduit.env";
> +      description = ''
> +        Path to file containing sensitive environment variables.
> +        Some variables that can be considered secrets are:
> +
> +        - CONDUIT_JWT_SECRET:
> +          The secret used in the JWT to enable JWT login without it a 400 error will be returned

```suggestion
          The secret used to enable JWT login. Without it a 400 error will be returned.
```
