From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neowall: init at 0.4.2
Date: Sun, 07 Dec 2025 13:07:47 +0000
Message-ID: <468526.rc2596297028@nixpkgs.nixlore.dev>
In-Reply-To: <468526.patch.c7d0ac1d83e4@nixpkgs.nixlore.dev>
References: <468526@nixpkgs.nixlore.dev> <468526.patch.c7d0ac1d83e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468526#discussion_r2596297028
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neowall/package.nix b/pkgs/by-name/ne/neowall/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    tag = "v${finallAttrs.version}";
> +    hash = "sha256-q/M79ol4l4YIsewP50/6I2C5zKmF1Bc4mgIC896qxPY=";
> +  };
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    wayland-scanner
> +    installShellFiles

You didn't use it
