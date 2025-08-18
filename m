From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/matrix-conduit: add secretFile option
Date: Mon, 18 Aug 2025 14:17:46 +0000
Message-ID: <432008.rc2282548003@nixpkgs.nixlore.dev>
In-Reply-To: <432008.patch.72c53ee013dd@nixpkgs.nixlore.dev>
References: <432008@nixpkgs.nixlore.dev> <432008.patch.72c53ee013dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432008#discussion_r2282548003
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/conduit.nix b/nixos/modules/services/matrix/conduit.nix
> @@ -112,6 +131,7 @@ in
>          <https://docs.conduit.rs/configuration.html>
>          for details on supported values.
>          Note that database_path can not be edited because the service's reliance on systemd StateDir.
> +        For secrets use secretFile option instead.

```suggestion
        For secrets use the `secretFile` option instead.
```
