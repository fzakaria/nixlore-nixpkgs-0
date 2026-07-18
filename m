From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sview: 26_02 -> 26_07
Date: Sat, 18 Jul 2026 09:49:59 +0000
Message-ID: <542664.rc3608118983@nixpkgs.nixlore.dev>
In-Reply-To: <542664.patch.0df8d818864e@nixpkgs.nixlore.dev>
References: <542664@nixpkgs.nixlore.dev> <542664.patch.0df8d818864e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542664#discussion_r3608118983
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sv/sview/package.nix b/pkgs/by-name/sv/sview/package.nix
> @@ -24,13 +24,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "sview";
> -  version = "26_02";
> +  version = "26_07";

This should be `26.07`, though it's been wrong before this update as well of course.
The src tag may then use `tag = lib.replaceStrings "." "_" version;`
