From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.firedrake-fiat: 2025.4.0 -> 2025.4.1
Date: Thu, 04 Sep 2025 00:15:58 +0000
Message-ID: <439362.rc2320513817@nixpkgs.nixlore.dev>
In-Reply-To: <439362.patch.1c28b775960e@nixpkgs.nixlore.dev>
References: <439362@nixpkgs.nixlore.dev> <439362.patch.1c28b775960e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439362#discussion_r2320513817
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/firedrake-fiat/default.nix b/pkgs/development/python-modules/firedrake-fiat/default.nix
> @@ -14,15 +14,14 @@
>  }:
>  
>  buildPythonPackage rec {
> -  pname = "firdrake-fiat";
> -  version = "2025.4.0";
> +  pname = "firderake-fiat";

```suggestion
  pname = "firedrake-fiat";
```
