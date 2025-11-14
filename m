From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-smart-release: init at 0.21.8
Date: Fri, 14 Nov 2025 13:19:40 +0000
Message-ID: <461485.rc2527484378@nixpkgs.nixlore.dev>
In-Reply-To: <461485.rc2526446065@nixpkgs.nixlore.dev>
References: <461485@nixpkgs.nixlore.dev> <461485.rc2526446065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461485#discussion_r2527484378
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-smart-release/package.nix b/pkgs/by-name/ca/cargo-smart-release/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  cargoHash = "sha256-oFuOf7RtV0nRHk0woV11gdqw0mtFskTydC6L/cZf6JE=";
> +
> +  nativeBuildInputs = [
> +    git
> +    pkg-config
> +  ];
> +
> +  buildInputs = [ openssl ];

Really? Or both? https://github.com/search?q=repo%3AGitoxideLabs%2Fcargo-smart-release%20git&type=code

Also I don't understand how git would work with a tarball without .git
