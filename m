From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Introduce NVIDIA(Mellanox) firmware and infiniband management tooling
Date: Fri, 12 Sep 2025 07:21:37 +0000
Message-ID: <440834.rc2343250489@nixpkgs.nixlore.dev>
In-Reply-To: <440834.patch.2ba161a195c4@nixpkgs.nixlore.dev>
References: <440834@nixpkgs.nixlore.dev> <440834.patch.2ba161a195c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440834#discussion_r2343250489
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ib/ib-mgmt/package.nix b/pkgs/by-name/ib/ib-mgmt/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +  zlib,
> +  glibc,
> +  ...
> +}:
> +
> +with lib;
> +
> +stdenv.mkDerivation rec {

Prefer finalAttrs instead of rec
