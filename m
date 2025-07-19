From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3.pkgs.sphinx-version-warning: Fix build with sphinx-prompt=1.10.0
Date: Sat, 19 Jul 2025 02:37:56 +0000
Message-ID: <426455.rc2217107198@nixpkgs.nixlore.dev>
In-Reply-To: <426455.patch.0b713293a9ce@nixpkgs.nixlore.dev>
References: <426455@nixpkgs.nixlore.dev> <426455.patch.0b713293a9ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426455#discussion_r2217107198
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-prompt/default.nix b/pkgs/development/python-modules/sphinx-prompt/default.nix
> @@ -18,14 +18,14 @@
>  
>  buildPythonPackage rec {
>    pname = "sphinx-prompt";
> -  version = "1.7.0"; # read before updating past 1.7.0 https://github.com/sbrunner/sphinx-prompt/issues/398
> +  version = "1.10.0"; # read before updating past 1.7.0 https://github.com/sbrunner/sphinx-prompt/issues/398

```suggestion
  version = "1.10.0";
```
