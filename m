From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ubpm: 0.10.0 -> 0.13.0-unstable-2025-10-18, migrate to pkgs/by-name, migrate from `Qt5` to `Qt6`
Date: Thu, 11 Dec 2025 08:17:21 +0000
Message-ID: <460553.rc2609616393@nixpkgs.nixlore.dev>
In-Reply-To: <460553.patch.35fd0f77beb3@nixpkgs.nixlore.dev>
References: <460553@nixpkgs.nixlore.dev> <460553.patch.35fd0f77beb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460553#discussion_r2609616393
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ub/ubpm/package.nix b/pkgs/by-name/ub/ubpm/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  qt6,
> +  udev,
> +  pkg-config,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "ubpm";
> +  version = "1.13.0-unstable-2025-09-17";

This should probably be 10-18
