From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] treewide: use copyDesktopItems for desktop entry installation
Date: Fri, 13 Nov 2026 22:50:50 +0000
Message-ID: <565437.rc4569565498@nixpkgs.nixlore.dev>
In-Reply-To: <565437.patch.3c535c2dd707@nixpkgs.nixlore.dev>
References: <565437@nixpkgs.nixlore.dev> <565437.patch.3c535c2dd707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565437#discussion_r4569565498
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/worldofgoo/package.nix b/pkgs/by-name/wo/worldofgoo/package.nix
> @@ -62,15 +67,17 @@ stdenv.mkDerivation rec {
>    '';
>  
>    installPhase = ''
> +    runHook preInstall
> +
>      mkdir -p $out/bin $out/share/applications $out/share/icons/hicolor/256x256/apps

```suggestion
    mkdir -p $out/bin $out/share/icons/hicolor/256x256/apps
```
