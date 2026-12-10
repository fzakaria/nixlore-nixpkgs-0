From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.readme-renderer: 45.0 -> 46.0, correct optional-dependencies, fail hard if optional dependencies are missing
Date: Thu, 10 Dec 2026 04:17:35 +0000
Message-ID: <600034.rc4867392377@nixpkgs.nixlore.dev>
In-Reply-To: <600034.patch.b5931bbbe07c@nixpkgs.nixlore.dev>
References: <600034@nixpkgs.nixlore.dev> <600034.patch.b5931bbbe07c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600034#discussion_r4867392377
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210041735.oye_h7jQmjXg-WhKQPyjCXIaIscnJwC1ItBiRw28TiM@z>

> diff --git a/pkgs/development/python-modules/comrak/default.nix b/pkgs/development/python-modules/comrak/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  cargoDeps = rustPlatform.fetchCargoVendor {
> +    inherit (finalAttrs) pname version src;
> +    hash = "sha256-FVburduePJwF8CdaEo0gn7wVqJUDJwYX7QOngPal/fw=";
> +  };
> +
> +  nativeBuildInputs = [
> +    cargo

```suggestion
```
