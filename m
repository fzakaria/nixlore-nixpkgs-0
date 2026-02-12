From: "nightkr" <nightkr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lappverk: init at 0.1.0
Date: Thu, 12 Feb 2026 18:47:21 +0000
Message-ID: <474975.rc2800516469@nixpkgs.nixlore.dev>
In-Reply-To: <474975.rc2650590571@nixpkgs.nixlore.dev>
References: <474975@nixpkgs.nixlore.dev> <474975.rc2650590571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474975#discussion_r2800516469
X-GitHub-Login: nightkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lappverk/package.nix b/pkgs/by-name/la/lappverk/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  zlib,
> +  stdenv,
> +  darwin,
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "lappverk";
> +  version = "unstable-2025-08-15";

Oh huh, I thought I had cut 0.1.0 already. I should probably do that...
