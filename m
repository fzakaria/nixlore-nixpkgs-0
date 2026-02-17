From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.sacremoses: 0.0.35 -> 0.1.1
Date: Tue, 17 Feb 2026 17:59:22 +0000
Message-ID: <491271.rc2818337948@nixpkgs.nixlore.dev>
In-Reply-To: <491271.patch.e60e61c60030@nixpkgs.nixlore.dev>
References: <491271@nixpkgs.nixlore.dev> <491271.patch.e60e61c60030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491271#discussion_r2818337948
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sacremoses/default.nix b/pkgs/development/python-modules/sacremoses/default.nix
> @@ -3,29 +3,29 @@
> [...]
>    pytest,
>  }:
>  
>  buildPythonPackage rec {
>    pname = "sacremoses";
> -  version = "0.0.35";
> +  version = "0.1.1";
>    format = "setuptools";

```suggestion
  pyproject = true;
```
