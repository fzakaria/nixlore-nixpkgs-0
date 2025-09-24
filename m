From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Introduce NVIDIA(Mellanox) firmware and infiniband management tooling
Date: Wed, 24 Sep 2025 07:10:11 +0000
Message-ID: <440834.rc2374689105@nixpkgs.nixlore.dev>
In-Reply-To: <440834.rc2343249875@nixpkgs.nixlore.dev>
References: <440834@nixpkgs.nixlore.dev> <440834.rc2343249875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440834#discussion_r2374689105
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ib/ib-mgmt/package.nix b/pkgs/by-name/ib/ib-mgmt/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +  p7zip,
> +  patchelf,
> +  zlib,
> +  glibc,
> +  ...
> +}:
> +
> +with lib;

oops, sorry for being lazy!
