From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Introduce NVIDIA(Mellanox) firmware and infiniband management tooling
Date: Fri, 12 Sep 2025 07:23:58 +0000
Message-ID: <440834.rc2343255288@nixpkgs.nixlore.dev>
In-Reply-To: <440834.patch.b20f0f81815d@nixpkgs.nixlore.dev>
References: <440834@nixpkgs.nixlore.dev> <440834.patch.b20f0f81815d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440834#discussion_r2343255288
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mf/mft/package.nix b/pkgs/by-name/mf/mft/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +  usbutils,
> +  zlib,
> +  ...
> +}:
> +
> +with lib;
> +
> +stdenv.mkDerivation rec {

Same
