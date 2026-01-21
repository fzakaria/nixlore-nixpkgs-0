From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.polyfactory: disable failing test
Date: Wed, 21 Jan 2026 14:52:52 +0000
Message-ID: <482286.rc2712930144@nixpkgs.nixlore.dev>
In-Reply-To: <482286.rc2712896358@nixpkgs.nixlore.dev>
References: <482286@nixpkgs.nixlore.dev> <482286.rc2712896358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482286#discussion_r2712930144
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/polyfactory/default.nix b/pkgs/development/python-modules/polyfactory/default.nix
> @@ -49,6 +49,7 @@ buildPythonPackage rec {
>  
>    disabledTestPaths = [
>      "tests/test_beanie_factory.py"
> +    "tests/test_msgspec_factory.py"

Well, actually it's the only change, so I'll close this instead
