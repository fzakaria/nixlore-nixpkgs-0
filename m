From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradient: init at 2.0.0, gradient-cli: init at 2.0.0, nixos/gradient: init module
Date: Wed, 14 Oct 2026 11:01:55 +0000
Message-ID: <506976.rc4269923276@nixpkgs.nixlore.dev>
In-Reply-To: <506976.patch.ba52e85bdd8f@nixpkgs.nixlore.dev>
References: <506976@nixpkgs.nixlore.dev> <506976.patch.ba52e85bdd8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506976#discussion_r4269923276
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gradient/package.nix b/pkgs/by-name/gr/gradient/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    gitMinimal
> +    gradient-nix
> +    openssl
> +    zstd
> +  ];

Are there other vendored libs in crates? we want to devendor all of them.
