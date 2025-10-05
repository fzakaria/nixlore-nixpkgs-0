From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] {python3packages.py,}meshlab: 2023.12 -> 2025.07 + use system dependencies , and update dependencies
Date: Sun, 05 Oct 2025 20:44:27 +0000
Message-ID: <445078.rc2404659996@nixpkgs.nixlore.dev>
In-Reply-To: <445078.rc2378074936@nixpkgs.nixlore.dev>
References: <445078@nixpkgs.nixlore.dev> <445078.rc2378074936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445078#discussion_r2404659996
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libigl/package.nix b/pkgs/by-name/li/libigl/package.nix
> @@ -20,6 +20,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>    installPhase = ''
>      mkdir -p $out/include
>      cp -r include/igl $out/include
> +    rm -rf $out/include/igl/opengl

Yes, those are installed on all platforms : `installPhase` is `cp -r include/igl $out/include`
