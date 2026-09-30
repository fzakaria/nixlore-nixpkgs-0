From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] comrade: init at 0.2.2
Date: Wed, 30 Sep 2026 14:51:20 +0000
Message-ID: <568656.rc4145973254@nixpkgs.nixlore.dev>
In-Reply-To: <568656.rc4145935518@nixpkgs.nixlore.dev>
References: <568656@nixpkgs.nixlore.dev> <568656.rc4145935518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568656#discussion_r4145973254
X-GitHub-Login: MiniHarinn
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

blocking, please fix this! We should let `mkDerivation` set this instead of overriding it.
