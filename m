From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pythonRelaxBuildSystemHook: init
Date: Thu, 26 Nov 2026 00:03:36 +0000
Message-ID: <590048.rc4702347056@nixpkgs.nixlore.dev>
In-Reply-To: <590048.rc4662048829@nixpkgs.nixlore.dev>
References: <590048@nixpkgs.nixlore.dev> <590048.rc4662048829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590048#discussion_r4702347056
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/onvif-python/default.nix b/pkgs/development/python-modules/onvif-python/default.nix
> @@ -22,10 +22,7 @@ buildPythonPackage (finalAttrs: {
>      hash = "sha256-srLi8RzEqbV2Qre78d2QvGXXaqzuirhBOAT0wJkPzZE=";
>    };
> 
> -  postPatch = ''
> -    substituteInPlace pyproject.toml \
> -      --replace-fail "wheel>=0.48.0,<1.0.0" "wheel"
> -  '';
> +  pythonRelaxBuildSystem = true;

Yes, makes more sense.
