From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ramparts: init at 0.8.10
Date: Wed, 30 Jul 2025 17:54:02 +0000
Message-ID: <429493.rc2243468895@nixpkgs.nixlore.dev>
In-Reply-To: <429493.patch.b5ba37329fc8@nixpkgs.nixlore.dev>
References: <429493@nixpkgs.nixlore.dev> <429493.patch.b5ba37329fc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429493#discussion_r2243468895
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/ramparts/package.nix b/pkgs/by-name/ra/ramparts/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    owner = "getjavelin";
> +    repo = "ramparts";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-+MVVO9KV0Iej+jBdYpSMLHBwGYpvOqyKOuG78GIwaX0=";
> +  };
> +
> +  cargoLock.lockFile = ./Cargo.lock;
> +

I recommend filing an issue to include this upstream
