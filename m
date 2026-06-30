From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyper8 init at 1.0.1
Date: Tue, 30 Jun 2026 18:39:02 +0000
Message-ID: <537137.rc3501071776@nixpkgs.nixlore.dev>
In-Reply-To: <537137.patch.b42b7c89d063@nixpkgs.nixlore.dev>
References: <537137@nixpkgs.nixlore.dev> <537137.patch.b42b7c89d063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537137#discussion_r3501071776
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyper8/package.nix b/pkgs/by-name/hy/hyper8/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    repo = "hyper8";
> +    url = "https://codeberg.org/simonrepp/hyper8/archive/${version}.tar.gz";
> +    rev = version;
> +    hash = "sha256-pvtQPL/hPgoKDLYWC/IL04db7Q/FUlgiExthu4xBQEw=";
> +  };
> +  __structuredAttrs = true;
> +
> +  cargoDeps = pkgs.rustPlatform.fetchCargoVendor {

Why did you not use `cargoHash = "...";`? It is a bit more concise.
