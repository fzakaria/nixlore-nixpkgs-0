From: "SeTSeR" <SeTSeR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doublecmd: add aarch64-darwin build and bump version
Date: Wed, 04 Nov 2026 18:56:34 +0000
Message-ID: <582683.rc4471914804@nixpkgs.nixlore.dev>
In-Reply-To: <582683.patch.72379b53fab0@nixpkgs.nixlore.dev>
References: <582683@nixpkgs.nixlore.dev> <582683.patch.72379b53fab0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582683#discussion_r4471914804
X-GitHub-Login: SeTSeR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/doublecmd/package.nix b/pkgs/by-name/do/doublecmd/package.nix
> @@ -86,7 +109,7 @@ stdenv.mkDerivation (finalAttrs: {
>      license = lib.licenses.gpl2Plus;
>      mainProgram = "doublecmd";
>      maintainers = [ ];
> -    platforms = lib.platforms.linux;
> +    platforms = lib.platforms.linux ++ [ "aarch64-darwin" ];

Isn’t it the same that just `lib.platforms.darwin` now? AFAIK x86_64-darwin is not supported anymore.
