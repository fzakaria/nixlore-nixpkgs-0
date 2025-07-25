From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pygments: 2.19.1 -> 2.19.2
Date: Fri, 25 Jul 2025 18:14:06 +0000
Message-ID: <428030.rc2231747787@nixpkgs.nixlore.dev>
In-Reply-To: <428030.patch.2f9f0ac7054e@nixpkgs.nixlore.dev>
References: <428030@nixpkgs.nixlore.dev> <428030.patch.2f9f0ac7054e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428030#discussion_r2231747787
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygments/default.nix b/pkgs/development/python-modules/pygments/default.nix
> @@ -15,14 +15,14 @@
> [...]
>  
>      disabled = pythonOlder "3.8"; # 2.18.0 requirement
>  
>      src = fetchPypi {
>        inherit pname version;
> -      hash = "sha256-YcFtKoV23AZJ2fOeCJtfArzSf7oQ2PtNzCgXP3pFFR8=";
> +      hash = "sha256-Y2yyR3zsf4lSU2lwvFM7xDdDVC9wOSrgJjdGAK3VuIc=";
>      };

I was able to successfully use
```nix
fetchFromGitHub {
  owner = "pygments";
  repo = "pygments";
  tag = version;
  hash = "";
};
```
