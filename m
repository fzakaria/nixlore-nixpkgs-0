From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] metis: 5.1.0 -> 5.2.1 + cmake4 patch; gklib: init at 5.1.1-unstable-2025-07-15
Date: Thu, 18 Sep 2025 21:24:14 +0000
Message-ID: <444054.rc2361229877@nixpkgs.nixlore.dev>
In-Reply-To: <444054.rc2361185497@nixpkgs.nixlore.dev>
References: <444054@nixpkgs.nixlore.dev> <444054.rc2361185497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444054#discussion_r2361229877
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gk/gklib/package.nix b/pkgs/by-name/gk/gklib/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    (lib.cmakeBool "NO_X86" (!stdenv.hostPlatform.isx86_64))
> +  ];
> +
> +  meta = {
> +    description = "Library of various helper routines and frameworks used by many of the lab's software";
> +    homepage = "https://github.com/KarypisLab/GKlib";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ natsukium ];

You can add me to be the maintainer of gklib/metis.
