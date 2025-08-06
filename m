From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] air-formatter: 0.7.0 -> 0.7.1
Date: Wed, 06 Aug 2025 08:16:55 +0000
Message-ID: <431253.rc2256319710@nixpkgs.nixlore.dev>
In-Reply-To: <431253.rc2256303351@nixpkgs.nixlore.dev>
References: <431253@nixpkgs.nixlore.dev> <431253.rc2256303351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431253#discussion_r2256319710
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/air-formatter/package.nix b/pkgs/by-name/ai/air-formatter/package.nix
> @@ -7,19 +7,19 @@
> [...]
>      tag = finalAttrs.version;
> -    hash = "sha256-jFOhTol5e3TcU217HgcCKutydTePmc5/viilgiJqpqE=";
> +    hash = "sha256-FGucu5emmBtxVloun7Kh+MWKZDYdKw+75L7g3GqQ7Tw=";
>    };
>  
>    # Remove duplicate entries from cargo lock
> -  cargoPatches = [ ./cargo-lock.patch ];
> +  # cargoPatches = [ ./cargo-lock.patch ];

Definitely. Done!
