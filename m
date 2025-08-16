From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] radicle-desktop: init at unstable-2025-08-15
Date: Sat, 16 Aug 2025 19:27:33 +0000
Message-ID: <434069.rc2280561675@nixpkgs.nixlore.dev>
In-Reply-To: <434069.rc2280434454@nixpkgs.nixlore.dev>
References: <434069@nixpkgs.nixlore.dev> <434069.rc2280434454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434069#discussion_r2280561675
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radicle-desktop/package.nix b/pkgs/by-name/ra/radicle-desktop/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +    repo = "twemoji";
> +    rev = "v14.0.2";
> +    hash = "sha256-YoOnZ5uVukzi/6bLi22Y8U5TpplPzB7ji42l+/ys5xI=";
> +  };
> +in
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "radicle-desktop";
> +  version = "unstable-2025-08-15";

Ah, I didn't see that they use that instead. The `Cargo.toml` files are empty that's why I chose unstable.
