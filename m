From: "dvn0" <dvn0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] comrade: init at 0.2.2
Date: Wed, 30 Sep 2026 15:04:37 +0000
Message-ID: <568656.rc4146113290@nixpkgs.nixlore.dev>
In-Reply-To: <568656.rc4145935518@nixpkgs.nixlore.dev>
References: <568656@nixpkgs.nixlore.dev> <568656.rc4145935518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568656#discussion_r4146113290
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comrade/package.nix b/pkgs/by-name/co/comrade/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  libssh,
> +  openssl,
> +  libjuice,
> +  kcp,
> +  libdht,
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  name = "comrade";

Yea, good catch. That's what I get for copying that part from upstream's flake.nix.
