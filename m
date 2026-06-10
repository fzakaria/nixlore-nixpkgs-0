From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] redisearch: int at 8.8.0
Date: Wed, 10 Jun 2026 14:04:11 +0000
Message-ID: <526088.rc3388955105@nixpkgs.nixlore.dev>
In-Reply-To: <526088.rc3339963145@nixpkgs.nixlore.dev>
References: <526088@nixpkgs.nixlore.dev> <526088.rc3339963145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526088#discussion_r3388955105
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/redisearch/package.nix b/pkgs/by-name/re/redisearch/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +  libxcrypt,
> +  nix-update-script,
> +  openssl,
> +  redis,
> +  replaceVars,
> +  robin-map,
> +  rustPlatform,
> +  spdlog,

Package is now separate with 0e72a8d86e02be9aeb14ac7bade7ad03b496df16.
