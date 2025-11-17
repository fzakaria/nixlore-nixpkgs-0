From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drawy: init at 1.0.0-alpha-unstable-2025-11-16
Date: Mon, 17 Nov 2025 13:50:15 +0000
Message-ID: <462071.rc2534151296@nixpkgs.nixlore.dev>
In-Reply-To: <462071.patch.70f8fa6e1268@nixpkgs.nixlore.dev>
References: <462071@nixpkgs.nixlore.dev> <462071.patch.70f8fa6e1268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462071#discussion_r2534151296
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/drawy/package.nix b/pkgs/by-name/dr/drawy/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  stdenv,
> +  fetchFromGitHub,
> +  cmake,
> +  qt6,
> +  nix-update-script,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {

If you don't use `finalAttrs` please remove it
