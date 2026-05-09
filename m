From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odp-dpdk: fix build with intel-ipsec-mb and gcc 15
Date: Sat, 09 May 2026 05:50:35 +0000
Message-ID: <518036.rc3212570058@nixpkgs.nixlore.dev>
In-Reply-To: <518036.rc3210250652@nixpkgs.nixlore.dev>
References: <518036@nixpkgs.nixlore.dev> <518036.rc3210250652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518036#discussion_r3212570058
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/od/odp-dpdk/package.nix b/pkgs/by-name/od/odp-dpdk/package.nix
> @@ -44,6 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
>          ./dpdk_25.03.patch
>        ];
>      })
> +    intel-ipsec-mb

Yes, I'm thinking the same way, since that input is not directly related to this package.
