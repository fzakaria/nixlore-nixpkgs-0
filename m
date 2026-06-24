From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fresh-editor: 0.3.10 -> 0.4.1
Date: Wed, 24 Jun 2026 05:59:06 +0000
Message-ID: <532786.rc3464870556@nixpkgs.nixlore.dev>
In-Reply-To: <532786.rc3460144430@nixpkgs.nixlore.dev>
References: <532786@nixpkgs.nixlore.dev> <532786.rc3460144430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532786#discussion_r3464870556
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/fresh-editor/package.nix b/pkgs/by-name/fr/fresh-editor/package.nix
> @@ -32,10 +33,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>  
>    nativeCheckInputs = [
> +    python3
>      gitMinimal
>      rustPlatform.bindgenHook
>    ];
>  
> +  runtimeDeps = [ python3 ];

having a quick look at the nixpkgs sources, I can't even find runtimeDeps as a supported attribute of `buildRustPackage`, also https://nixos.org/manual/nixpkgs/stable/ does not seem to document it. Do you have any better documentation link about it?
