From: "Noderyos" <Noderyos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jaero: init at 1.0.4.14-unstable-2023-11-21
Date: Thu, 13 Nov 2025 13:55:46 +0000
Message-ID: <460681.rc2523566740@nixpkgs.nixlore.dev>
In-Reply-To: <460681.rc2523488901@nixpkgs.nixlore.dev>
References: <460681@nixpkgs.nixlore.dev> <460681.rc2523488901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460681#discussion_r2523566740
X-GitHub-Login: Noderyos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jaero/package.nix b/pkgs/by-name/ja/jaero/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    repo = "JFFT";
> +    rev = "4b74486e58e1d266f1cc3c570f3d073d40c353d6";
> +    hash = "sha256-GDagnbbYT6Xn8IQ7YH7giBiNqSYYkyyTqInlvT5TZZA=";
> +  };
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "jaero";
> +  version = "v1.0.4.14-unstable-2023-11-21";

There have been more than two years of commits since the last release, so I thought it would be interesting to include them, but if it's better to use the latest version, I can change it.
