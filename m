From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vixl: init at 8.0.0
Date: Sun, 21 Sep 2025 17:11:25 +0000
Message-ID: <444925.rc2366313004@nixpkgs.nixlore.dev>
In-Reply-To: <444925.patch.b15e124ee85f@nixpkgs.nixlore.dev>
References: <444925@nixpkgs.nixlore.dev> <444925.patch.b15e124ee85f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444925#discussion_r2366313004
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vixl/package.nix b/pkgs/by-name/vi/vixl/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  meson,
> +  fetchpatch,
> +  multimarkdown,
> +  ninja,
> +  pkg-config,
> +}:
> +
> +stdenv.mkDerivation rec {

consider using finalAttrs
