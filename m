From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] build-support/php: improve PHP builder stability
Date: Wed, 10 Dec 2025 07:35:38 +0000
Message-ID: <459254.rc2605531055@nixpkgs.nixlore.dev>
In-Reply-To: <459254.rc2604623556@nixpkgs.nixlore.dev>
References: <459254@nixpkgs.nixlore.dev> <459254.rc2604623556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459254#discussion_r2605531055
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/composer/default.nix b/pkgs/development/php-packages/composer/default.nix
> @@ -94,7 +94,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>  
>      outputHashMode = "recursive";
>      outputHashAlgo = "sha256";
> -    outputHash = "sha256-gnCPcp+c2dFL+9MJf0JRCQ5E95/dET1F0ZZAYj/rWq4=";
> +    outputHash = "sha256-Fe/aCn77nVuUc1Bp2TCZHJxe5oh4fwWw9Lj4So89pmE=";

I have updated the Composer derivation, finally re-used `php.buildComposerProject2`, removed the custom phases. Much better now.
