From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitcoin: 30.2 -> 31.0
Date: Mon, 20 Apr 2026 22:13:54 +0000
Message-ID: <511775.rc3113966605@nixpkgs.nixlore.dev>
In-Reply-To: <511775.rc3111932186@nixpkgs.nixlore.dev>
References: <511775@nixpkgs.nixlore.dev> <511775.rc3111932186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511775#discussion_r3113966605
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/bitcoin/default.nix b/pkgs/applications/blockchains/bitcoin/default.nix
> @@ -71,6 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
>      boost
>      libevent
>      zeromq
> +    libsodium

This is the error I got when fiddling around with some custom builds of bitcoin last year, that provoked me into opening #474827.  But I never figured out the cause of this error.
