From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.foundrytools: init at 0.1.5
Date: Sat, 07 Mar 2026 22:10:45 +0000
Message-ID: <483275.rc2900689302@nixpkgs.nixlore.dev>
In-Reply-To: <483275.patch.20b6d30d2c40@nixpkgs.nixlore.dev>
References: <483275@nixpkgs.nixlore.dev> <483275.patch.20b6d30d2c40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483275#discussion_r2900689302
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/foundrytools/default.nix b/pkgs/development/python-modules/foundrytools/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  defcon,
> +  dehinter,
> +  fonttools,
> +  ttfautohint-py,
> +  ufo2ft,
> +  ufolib2,
> +  fetchFromGitHub,
> +  ufo-extractor,

```suggestion
  buildPythonPackage,
  fetchFromGitHub,
  
  # build-system
  setuptools,
  
  # dependencies
  afdko,
  cffsubr,
  defcon,
  dehinter,
  fonttools,
  ttfautohint-py,
  ufo2ft,
  ufolib2,
  ufo-extractor,
```
Cosmetic suggestion.
