From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] {swt,tuxguitar}: several small fixes
Date: Tue, 13 Jan 2026 10:11:53 +0000
Message-ID: <462254.rc2685727418@nixpkgs.nixlore.dev>
In-Reply-To: <462254.rc2684400512@nixpkgs.nixlore.dev>
References: <462254@nixpkgs.nixlore.dev> <462254.rc2684400512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462254#discussion_r2685727418
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuxguitar/package.nix b/pkgs/by-name/tu/tuxguitar/package.nix
> @@ -75,8 +75,9 @@ stdenv.mkDerivation (finalAttrs: {
>      '';
>      homepage = "https://github.com/helge17/tuxguitar";
>      sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
> -    license = lib.licenses.lgpl2;
> +    license = lib.licenses.lgpl2Plus;

the sourceforge website says lgplv2.0 while LICENSE in src tar.gz says lgpl 2.1 

https://sourceforge.net/projects/tuxguitar/

https://sourceforge.net/projects/tuxguitar/files/TuxGuitar/TuxGuitar-1.5.6/tuxguitar-1.5.6-src.tar.gz/download
