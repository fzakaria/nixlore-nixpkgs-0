From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weathr: init at 1.4.0
Date: Wed, 25 Feb 2026 09:40:43 +0000
Message-ID: <489687.rc2851915754@nixpkgs.nixlore.dev>
In-Reply-To: <489687.patch.038c6af60d18@nixpkgs.nixlore.dev>
References: <489687@nixpkgs.nixlore.dev> <489687.patch.038c6af60d18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489687#discussion_r2851915754
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/weathr/package.nix b/pkgs/by-name/we/weathr/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    "--skip=test_weather_client_integration_cache_invalidation"
> +    "--skip=test_weather_client_integration_realistic_weather_ranges"
> +  ];
> +
> +  meta = {
> +    description = "Terminal weather app with ascii animation";
> +    homepage = "https://github.com/veirt/weathr";
> +    license = with lib.licenses; [gpl3Plus];

formatting is wrong, use nixfmt again.
