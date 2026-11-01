From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] various: fix darwin builds and unbreak (1/4)
Date: Sun, 01 Nov 2026 22:50:40 +0000
Message-ID: <581955.rc4437691126@nixpkgs.nixlore.dev>
In-Reply-To: <581955.r5730647346@nixpkgs.nixlore.dev>
References: <581955@nixpkgs.nixlore.dev> <581955.r5730647346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581955#discussion_r4437691126
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alcom/package.nix b/pkgs/by-name/al/alcom/package.nix
> @@ -75,7 +75,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
>        Scrumplex
>        ImSapphire
>      ];
> -    broken = stdenv.hostPlatform.isDarwin;

`alcom` already have an open PR handling this properly https://github.com/NixOS/nixpkgs/pull/579048

Same changes I ended up with locally while investigating it, I only found the open PR now. :P
