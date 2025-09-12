From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Introduce NVIDIA(Mellanox) firmware and infiniband management tooling
Date: Fri, 12 Sep 2025 07:24:57 +0000
Message-ID: <440834.rc2343257421@nixpkgs.nixlore.dev>
In-Reply-To: <440834.patch.88298dc1c649@nixpkgs.nixlore.dev>
References: <440834@nixpkgs.nixlore.dev> <440834.patch.88298dc1c649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440834#discussion_r2343257421
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/mft/default.nix b/pkgs/os-specific/linux/mft/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  kernel,
> +  mft-pkg,
> +  ...
> +}:
> +
> +with lib;
> +
> +stdenv.mkDerivation rec {

Same
