From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omp: init at 18.1.17
Date: Mon, 17 Aug 2026 16:45:58 +0000
Message-ID: <552262.rc3797299874@nixpkgs.nixlore.dev>
In-Reply-To: <552262.rc3797251480@nixpkgs.nixlore.dev>
References: <552262@nixpkgs.nixlore.dev> <552262.rc3797251480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552262#discussion_r3797299874
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oh/oh-my-pi/package.nix b/pkgs/by-name/oh/oh-my-pi/package.nix
> @@ -0,0 +1,240 @@
> [...]
> +
> +  cargoDeps = rustPlatform.fetchCargoVendor {
> +    inherit (finalAttrs) src;
> +    hash = "sha256-LzBuO6T13J7oG4mvsOG2faBIkbN7b636iaLrUuLDDvA=";
> +  };
> +
> +  # Upstream requires Bun >= 1.3.14, but Nixpkgs currently provides Bun 1.3.13.
> +  # Bypass the strict semver check to allow running under pkgs.bun until Nixpkgs updates Bun.

I was going to babysit it until @Eveeifyeve ships the bun wrappers since I was talking with him in the meantime, but yeah I might as well just remove it
