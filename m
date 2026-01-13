From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] {swt,tuxguitar}: several small fixes
Date: Tue, 13 Jan 2026 10:16:25 +0000
Message-ID: <462254.rc2685744689@nixpkgs.nixlore.dev>
In-Reply-To: <462254.rc2684400512@nixpkgs.nixlore.dev>
References: <462254@nixpkgs.nixlore.dev> <462254.rc2684400512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462254#discussion_r2685744689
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

no statement about license terms is found in java source code and it is not possible to contact former dev to clarify whether it is 2.0 or 2.1

> moved on github version 6.4 by helge17 the former dev passed away 2 years ago lot has been done but lot is to be done, good when you play back but a waste of time for creating a tab it's not a poor project, but updating is much to slow 

https://sourceforge.net/projects/tuxguitar/
