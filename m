From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] muon: 0.4.0 -> 0.5.0, unbreak on darwin, enable tests
Date: Wed, 03 Sep 2025 11:22:38 +0000
Message-ID: <435249.rc2318657956@nixpkgs.nixlore.dev>
In-Reply-To: <435249.patch.5a64c8630bf7@nixpkgs.nixlore.dev>
References: <435249@nixpkgs.nixlore.dev> <435249.patch.5a64c8630bf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435249#discussion_r2318657956
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/muon/package.nix b/pkgs/by-name/mu/muon/package.nix
> @@ -133,17 +123,39 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      hash = "sha256-z4Fc1lr/m2MwIwhXJwoFWpzeNg+udzMxuw5Q/zVvpSM=";
> +    };
> +  };
> +  passthru.updateScript = callPackage ./update.nix { };
> +
> +  meta = {
> +    homepage = "https://muon.build";
> +    description = "An implementation of the meson build system in C99";

```suggestion
    description = "Implementation of the meson build system in C99";
```
