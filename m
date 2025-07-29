From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] caesium-image-compressor: init at 2.8.5
Date: Tue, 29 Jul 2025 13:37:47 +0000
Message-ID: <429347.rc2239865681@nixpkgs.nixlore.dev>
In-Reply-To: <429347.patch.0923f15b1de7@nixpkgs.nixlore.dev>
References: <429347@nixpkgs.nixlore.dev> <429347.patch.0923f15b1de7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429347#discussion_r2239865681
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcaesium/package.nix b/pkgs/by-name/li/libcaesium/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    owner = "Lymphatus";
> +    repo = "libcaesium";
> +    tag = finalAttrs.version;
> +    hash = "sha256-PIdt7t0w5I6uG7QLT3487Wkv1Gj0LFiULgVzH3Gj12o=";
> +  };
> +
> +  cargoLock.lockFile = ./Cargo.lock;
> +

you may want to add an upstream issue about including the lock file in the repo
