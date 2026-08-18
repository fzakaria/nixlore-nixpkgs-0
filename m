From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.bqplot: 0.12.46 -> 0.13.1
Date: Tue, 18 Aug 2026 12:09:20 +0000
Message-ID: <553444.rc3803877037@nixpkgs.nixlore.dev>
In-Reply-To: <553444.patch.d7aafb2d0b0e@nixpkgs.nixlore.dev>
References: <553444@nixpkgs.nixlore.dev> <553444.patch.d7aafb2d0b0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553444#discussion_r3803877037
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bqscales/default.nix b/pkgs/development/python-modules/bqscales/default.nix
> @@ -81,7 +70,7 @@ buildPythonPackage (finalAttrs: {
>  
>    env.SKIP_JUPYTER_BUILDER = 1;
>  
> -  # no tests in PyPI dist
> +  # no tests

```suggestion
  # no python tests
```
they seem to have some headless chromium tests
