From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ramparts: init at 0.8.10
Date: Wed, 30 Jul 2025 17:54:23 +0000
Message-ID: <429493.rc2243469570@nixpkgs.nixlore.dev>
In-Reply-To: <429493.patch.b5ba37329fc8@nixpkgs.nixlore.dev>
References: <429493@nixpkgs.nixlore.dev> <429493.patch.b5ba37329fc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429493#discussion_r2243469570
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/ramparts/package.nix b/pkgs/by-name/ra/ramparts/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  buildInputs = [
> +    openssl
> +  ]
> +  ++ lib.optionals stdenv.isDarwin [
> +    darwin.apple_sdk.frameworks.Security
> +    darwin.apple_sdk.frameworks.SystemConfiguration
> +  ];

this may not be necessary anymore? May be auto included since the macos rework.
