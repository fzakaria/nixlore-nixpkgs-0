From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readest: 0.11.1 -> 0.11.4
Date: Thu, 11 Jun 2026 05:37:13 +0000
Message-ID: <529982.rc3393521124@nixpkgs.nixlore.dev>
In-Reply-To: <529982.patch.890c3e0ba087@nixpkgs.nixlore.dev>
References: <529982@nixpkgs.nixlore.dev> <529982.patch.890c3e0ba087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529982#discussion_r3393521124
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/readest/package.nix b/pkgs/by-name/re/readest/package.nix
> @@ -115,9 +117,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      pname = "tauri-plugin-turso";
>      version = finalAttrs.version;
>      src = "${finalAttrs.src}/apps/readest-app/src-tauri/plugins/tauri-plugin-turso";
> -    pnpm = pnpm_10;
> +    pnpm = pnpm_11;
>      fetcherVersion = 3;
> -    hash = "sha256-Jf/UaEaLUg/v9ZRInBCEfkDY4d6nwyAIegCMKZe0iAQ=";
> +    hash = "sha256-NEnZYXN83zYkkIJ5ZjzPqaaee+GE5jYGNGcaxzY9ae8=";

```
error: hash mismatch in fixed-output derivation '/nix/store/frhqky15aah7pr73k78s9xdszg6zw88y-tauri-plugin-turso-pnpm-deps.drv':
         specified: sha256-NEnZYXN83zYkkIJ5ZjzPqaaee+GE5jYGNGcaxzY9ae8=
            got:    sha256-RIoTkX0ivaM9EJt3fsLpZhHd2lE4ZtDnAi9syONXUus=
error: Cannot build '/nix/store/8bqc0dd8ls6hb7g7ww6v6sw19b81m8w4-tauri-plugin-turso-0.11.4.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/v2vcyi5ryvymk5zz6m56mhdyf02l388s-tauri-plugin-turso-0.11.4
```
