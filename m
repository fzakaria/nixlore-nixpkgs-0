From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iproute2: Don't add python dependency by default
Date: Thu, 25 Sep 2025 11:28:51 +0000
Message-ID: <445799.rc2378774859@nixpkgs.nixlore.dev>
In-Reply-To: <445799.rc2378762517@nixpkgs.nixlore.dev>
References: <445799@nixpkgs.nixlore.dev> <445799.rc2378762517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445799#discussion_r2378774859
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ip/iproute2/package.nix b/pkgs/by-name/ip/iproute2/package.nix
> @@ -87,6 +88,11 @@ stdenv.mkDerivation rec {
>      "CONFDIR=$(out)/etc/iproute2"
>    ];
>  
> +  postInstall = ''
> +    mkdir -p "$scripts"/bin
> +    mv $out/sbin/routel "$scripts"/bin/

Incorporated. Thank you!
