From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bittorrent-drand: init at 1.3.0
Date: Thu, 30 Apr 2026 04:29:28 +0000
Message-ID: <514654.rc3165640522@nixpkgs.nixlore.dev>
In-Reply-To: <514654.patch.6c88fc3e3a76@nixpkgs.nixlore.dev>
References: <514654@nixpkgs.nixlore.dev> <514654.patch.6c88fc3e3a76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514654#discussion_r3165640522
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bittensor-drand/default.nix b/pkgs/development/python-modules/bittensor-drand/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  nativeBuildInputs = with rustPlatform; [
> +    cargoSetupHook
> +    maturinBuildHook
> +  ];
> +
> +  pythonImportsCheck = [ "bittensor_drand" ];
> +

is there any way for you to run these? https://github.com/latent-to/bittensor-drand/tree/main/tests
