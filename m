From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitcoin: 30.2 -> 31.0
Date: Mon, 20 Apr 2026 22:45:31 +0000
Message-ID: <511775.rc3114072038@nixpkgs.nixlore.dev>
In-Reply-To: <511775.rc3111932186@nixpkgs.nixlore.dev>
References: <511775@nixpkgs.nixlore.dev> <511775.rc3111932186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511775#discussion_r3114072038
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/bitcoin/default.nix b/pkgs/applications/blockchains/bitcoin/default.nix
> @@ -71,6 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
>      boost
>      libevent
>      zeromq
> +    libsodium

I now merged https://github.com/NixOS/nixpkgs/pull/474827 which I have forgotten to merge earlier.

@0xB10C can you please rebase your PR on top of master and remove the libsodium addition?
