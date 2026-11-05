From: "Gordon01" <Gordon01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doublecmd: add aarch64-darwin build and bump version
Date: Thu, 05 Nov 2026 11:59:33 +0000
Message-ID: <582683.rc4480147133@nixpkgs.nixlore.dev>
In-Reply-To: <582683.rc4471914804@nixpkgs.nixlore.dev>
References: <582683@nixpkgs.nixlore.dev> <582683.rc4471914804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582683#discussion_r4480147133
X-GitHub-Login: Gordon01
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

Thank you, I didn't know about that. Just read: `doc/release-notes/rl-2611.section.md`.

Changed.
