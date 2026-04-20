From: "0xB10C" <0xB10C@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitcoin: 30.2 -> 31.0
Date: Mon, 20 Apr 2026 16:16:54 +0000
Message-ID: <511775.rc3112091614@nixpkgs.nixlore.dev>
In-Reply-To: <511775.rc3111932186@nixpkgs.nixlore.dev>
References: <511775@nixpkgs.nixlore.dev> <511775.rc3111932186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511775#discussion_r3112091614
X-GitHub-Login: 0xB10C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/bitcoin/default.nix b/pkgs/applications/blockchains/bitcoin/default.nix
> @@ -71,6 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
>      boost
>      libevent
>      zeromq
> +    libsodium

@roconnor you might have an opinion on this due to https://github.com/NixOS/nixpkgs/pull/474827
