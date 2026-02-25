From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weathr: init at 1.4.0
Date: Wed, 25 Feb 2026 10:10:41 +0000
Message-ID: <489687.rc2852078298@nixpkgs.nixlore.dev>
In-Reply-To: <489687.patch.038c6af60d18@nixpkgs.nixlore.dev>
References: <489687@nixpkgs.nixlore.dev> <489687.patch.038c6af60d18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489687#discussion_r2852078298
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/weathr/package.nix b/pkgs/by-name/we/weathr/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  # These test fail due to internet access requirement
> +  checkFlags = [
> +    "--skip=test_cache_invalidation"
> +    "--skip=test_weather_client_integration_cache_behavior"
> +    "--skip=test_weather_client_integration_cache_invalidation"
> +    "--skip=test_weather_client_integration_realistic_weather_ranges"
> +  ];
> +

Is there a way to add a `versionCheckHook` ?
