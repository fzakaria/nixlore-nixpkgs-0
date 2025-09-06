From: "linuxmobile" <linuxmobile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multiviewer-for-f1: 1.43.2 -> 2.1.0, fix build issues
Date: Sat, 06 Sep 2025 18:02:49 +0000
Message-ID: <440712.rc2328087360@nixpkgs.nixlore.dev>
In-Reply-To: <440712.rc2327974940@nixpkgs.nixlore.dev>
References: <440712@nixpkgs.nixlore.dev> <440712.rc2327974940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440712#discussion_r2328087360
X-GitHub-Login: linuxmobile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/multiviewer-for-f1/package.nix b/pkgs/by-name/mu/multiviewer-for-f1/package.nix
> @@ -83,13 +83,11 @@ stdenvNoCC.mkDerivation rec {
>      runHook preInstall
>  
>      mkdir -p $out/bin $out/share
> -    mv -t $out/share usr/share/* usr/lib/multiviewer-for-f1
> +    mv -t $out/share usr/share/* usr/lib/multiviewer
>  
> -    makeWrapper "$out/share/multiviewer-for-f1/MultiViewer for F1" $out/bin/multiviewer-for-f1 \
> +     makeWrapper "$out/share/multiviewer/multiviewer" $out/bin/multiviewer \

Thx u, let me fix
