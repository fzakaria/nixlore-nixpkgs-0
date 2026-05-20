From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.xdis: 6.1.8 -> 6.3.0
Date: Wed, 20 May 2026 09:06:44 +0000
Message-ID: <520088.rc3272614772@nixpkgs.nixlore.dev>
In-Reply-To: <520088.rc3258774926@nixpkgs.nixlore.dev>
References: <520088@nixpkgs.nixlore.dev> <520088.rc3258774926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520088#discussion_r3272614772
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uncompyle6/default.nix b/pkgs/development/python-modules/uncompyle6/default.nix
> @@ -20,6 +21,14 @@ buildPythonPackage rec {
>      hash = "sha256-eLdk1MhDsEVfs5223rQhpI1dPruEZTe6ZESv4QfE68E=";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "xdis-6.3.patch";

Yeah, that was a typo of mine :sweat_smile:
