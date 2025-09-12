From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vpp: patch CMakeLists.txt so that the AF_XDP plugin builds
Date: Fri, 12 Sep 2025 13:22:51 +0000
Message-ID: <442342.rc2344253768@nixpkgs.nixlore.dev>
In-Reply-To: <442342.r3216702811@nixpkgs.nixlore.dev>
References: <442342@nixpkgs.nixlore.dev> <442342.r3216702811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442342#discussion_r2344253768
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vp/vpp/package.nix b/pkgs/by-name/vp/vpp/package.nix
> @@ -116,7 +111,13 @@ stdenv.mkDerivation rec {
>      # af_xdp plugin
>      libelf
>      libbpf
> -    xdp-tools'
> +    xdp-tools
> +    zlib

Is zlib necessary here? Build seems to run fine without it.
