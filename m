From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.attrs-strict: fix tests
Date: Sat, 11 Apr 2026 21:54:30 +0000
Message-ID: <508956.rc3068646861@nixpkgs.nixlore.dev>
In-Reply-To: <508956.rc3068640541@nixpkgs.nixlore.dev>
References: <508956@nixpkgs.nixlore.dev> <508956.rc3068640541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508956#discussion_r3068646861
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/attrs-strict/default.nix b/pkgs/development/python-modules/attrs-strict/default.nix
> @@ -20,6 +20,10 @@ buildPythonPackage rec {
>      hash = "sha256-dDOD4Y57E+i8D0S4q+C6t7zjBTsS8q2UFiS22Dsp0Z8=";
>    };
>  
> +  patches = [
> +    ./fix-tests.patch

Yep added.
