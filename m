From: "SeTSeR" <SeTSeR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] far2l: Enable plugins
Date: Fri, 03 Jul 2026 03:50:51 +0000
Message-ID: <536419.rc3517365105@nixpkgs.nixlore.dev>
In-Reply-To: <536419.rc3516527477@nixpkgs.nixlore.dev>
References: <536419@nixpkgs.nixlore.dev> <536419.rc3516527477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536419#discussion_r3517365105
X-GitHub-Login: SeTSeR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/isle-portable/package.nix b/pkgs/by-name/is/isle-portable/package.nix
> @@ -18,7 +18,7 @@ let
>  
>    unpackedIso = runCommand "LEGO_ISLANDI-unpacked" { nativeBuildInputs = [ _7zz ]; } ''
>      mkdir "$out"
> -    7zz x ${legoIslandIso} -o"$out"
> +    ${_7zz}/bin/7zz x ${legoIslandIso} -o"$out"

Anyway, I reverted this change. Judging from other similar updates in nixpkgs, it is not my responsibility to ensure this package is working after my changes.
