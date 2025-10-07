From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] securefs: 0.13.1 -> 2.0.0
Date: Tue, 07 Oct 2025 11:45:18 +0000
Message-ID: <447057.rc2410348465@nixpkgs.nixlore.dev>
In-Reply-To: <447057.patch.fb77b0ee8f42@nixpkgs.nixlore.dev>
References: <447057@nixpkgs.nixlore.dev> <447057.patch.fb77b0ee8f42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447057#discussion_r2410348465
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/securefs/package.nix b/pkgs/by-name/se/securefs/package.nix
> @@ -3,26 +3,115 @@
> [...]
> +      description = "Dependency injection framework for C++";
> +      homepage = "https://github.com/google/fruit";
> +      license = lib.licenses.asl20;
> +      platforms = lib.platforms.linux;
> +    };
> +  });
> +
> +  uni-algo = stdenv.mkDerivation (finalAttrs: {

Why not make this a proper package?
