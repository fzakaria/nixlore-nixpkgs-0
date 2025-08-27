From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.lsprotocol: split 2023/2025 and use 2023 by default
Date: Wed, 27 Aug 2025 12:08:39 +0000
Message-ID: <437306.rc2303734176@nixpkgs.nixlore.dev>
In-Reply-To: <437306.patch.c2791d5dd4c5@nixpkgs.nixlore.dev>
References: <437306@nixpkgs.nixlore.dev> <437306.patch.c2791d5dd4c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437306#discussion_r2303734176
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lsprotocol/2023.nix b/pkgs/development/python-modules/lsprotocol/2023.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "lsprotocol";
> +  version = "2023.0.1";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.7";
> +

```suggestion
```
