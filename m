From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openttd-ttf: 0.8 -> 0.9.1, modernize, add passthru tests
Date: Mon, 26 Oct 2026 15:31:08 +0000
Message-ID: <579274.rc4379129787@nixpkgs.nixlore.dev>
In-Reply-To: <579274.patch.5d6eca884438@nixpkgs.nixlore.dev>
References: <579274@nixpkgs.nixlore.dev> <579274.patch.5d6eca884438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579274#discussion_r4379129787
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openttd-ttf/package.nix b/pkgs/by-name/op/openttd-ttf/package.nix
> @@ -24,30 +26,39 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> -    patchShebangs --build build.sh
> -  '';
> +  strictDeps = true;
>  
>    buildPhase = ''
>      runHook preBuild
> -    ./build.sh
> +    rm -rf ./ttf

Awaiting clarification at https://github.com/OpenTTD/OpenTTD-TTF/issues/29
