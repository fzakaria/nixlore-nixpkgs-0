From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.readme-renderer: 45.0 -> 46.0, correct optional-dependencies, fail hard if optional dependencies are missing
Date: Thu, 10 Dec 2026 04:17:43 +0000
Message-ID: <600034.rc4867393266@nixpkgs.nixlore.dev>
In-Reply-To: <600034.patch.b5931bbbe07c@nixpkgs.nixlore.dev>
References: <600034@nixpkgs.nixlore.dev> <600034.patch.b5931bbbe07c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600034#discussion_r4867393266
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210041743.TyE8u3QKED2kRjTA0VLMsc0HyFfEcI96opCl8Wqbxxk@z>

> diff --git a/pkgs/development/python-modules/comrak/default.nix b/pkgs/development/python-modules/comrak/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    hash = "sha256-FVburduePJwF8CdaEo0gn7wVqJUDJwYX7QOngPal/fw=";
> +  };
> +
> +  nativeBuildInputs = [
> +    cargo
> +    rustPlatform.cargoSetupHook
> +    rustPlatform.maturinBuildHook
> +    rustc

```suggestion
```
