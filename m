From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geogebra6: 6-0-794-0 -> 6-0-804-0
Date: Wed, 08 Jul 2026 12:51:27 +0000
Message-ID: <486962.rc3544053753@nixpkgs.nixlore.dev>
In-Reply-To: <486962.patch.3ec84d49a814@nixpkgs.nixlore.dev>
References: <486962@nixpkgs.nixlore.dev> <486962.patch.3ec84d49a814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486962#discussion_r3544053753
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geogebra6/package.nix b/pkgs/by-name/ge/geogebra6/package.nix
> @@ -73,14 +72,13 @@ let
>    };
>  
>    darwinPkg = stdenv.mkDerivation {
> -    inherit pname version;
> +    inherit pname;

You should still set the version here
```suggestion
    inherit pname;
    version = "6-0-915-1";
```
