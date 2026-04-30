From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bittorrent-wallet: init at 4.0.1
Date: Thu, 30 Apr 2026 04:32:07 +0000
Message-ID: <514657.rc3165646945@nixpkgs.nixlore.dev>
In-Reply-To: <514657.patch.c69ad2f5bc2b@nixpkgs.nixlore.dev>
References: <514657@nixpkgs.nixlore.dev> <514657.patch.c69ad2f5bc2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514657#discussion_r3165646945
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bittensor-wallet/default.nix b/pkgs/development/python-modules/bittensor-wallet/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  buildInputs = [
> +    openssl
> +    libsodium
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
> +
> +  pythonImportsCheck = [ "bittensor_wallet" ];
> +

could you also have these run? https://github.com/latent-to/btwallet
