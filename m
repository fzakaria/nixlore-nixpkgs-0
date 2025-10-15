From: "erooke" <erooke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.stockfish: init at 5.2.0
Date: Wed, 15 Oct 2025 18:41:37 +0000
Message-ID: <434628.rc2433600410@nixpkgs.nixlore.dev>
In-Reply-To: <434628.patch.1fda5e9b9d31@nixpkgs.nixlore.dev>
References: <434628@nixpkgs.nixlore.dev> <434628.patch.1fda5e9b9d31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434628#discussion_r2433600410
X-GitHub-Login: erooke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stockfish/default.nix b/pkgs/development/python-modules/stockfish/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ jamerrq ];
> +    longDescription = ''
> +      Python wrapper for the Stockfish chess engine. Requires the stockfish
> +      chess engine binary to be available in PATH or specified explicitly.
> +
> +      Usage with Nix:
> +      nix-shell -p 'python3.withPackages (ps: [ ps.stockfish ])' stockfish

I don't think including this here makes much sense.
