From: "ImSapphire" <ImSapphire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vrcx: 2025.08.17 -> 2025.09.10
Date: Wed, 10 Sep 2025 22:32:46 +0000
Message-ID: <441739.rc2338054035@nixpkgs.nixlore.dev>
In-Reply-To: <441739.patch.d002365bdacb@nixpkgs.nixlore.dev>
References: <441739@nixpkgs.nixlore.dev> <441739.patch.d002365bdacb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441739#discussion_r2338054035
X-GitHub-Login: ImSapphire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vr/vrcx/package.nix b/pkgs/by-name/vr/vrcx/package.nix
> @@ -61,21 +61,23 @@ buildNpmPackage {
> [...]
>      runHook preInstall
>  
>      mkdir -p "$out/share/vrcx"
>      cp -r build/*-unpacked/resources "$out/share/vrcx/"
> -    mkdir -p $out/share/vrcx/resources/app.asar.unpacked/build
> -    cp -r ${backend} "$out/share/vrcx/resources/app.asar.unpacked/build/Electron"
> +    mkdir -p "$out/share/vrcx/resources/app.asar.unpacked/build/Electron"
> +    cp -r ${backend}/build/Electron/* "$out/share/vrcx/resources/app.asar.unpacked/build/Electron/"

Same as before, why was this needed?
