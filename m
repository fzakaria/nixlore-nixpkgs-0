From: "Ciflire" <Ciflire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fancy-cat: 0.4.0 -> 0.6.0
Date: Fri, 13 Feb 2026 07:25:07 +0000
Message-ID: <489405.rc2802697344@nixpkgs.nixlore.dev>
In-Reply-To: <489405.rc2794050923@nixpkgs.nixlore.dev>
References: <489405@nixpkgs.nixlore.dev> <489405.rc2794050923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489405#discussion_r2802697344
X-GitHub-Login: Ciflire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fancy-cat/package.nix b/pkgs/by-name/fa/fancy-cat/package.nix
> @@ -12,28 +12,24 @@
> [...]
> -    zig_0_14
> -  ];
> -
> -  zigBuildFlags = [ "--release=fast" ];
> -
> -  buildInputs = [
> +    pkg-config
> +    zig_0_15

Think i know what you mean 
pkg-config + zig_0_15 -> nativeBuildInputs
the rest -> buildInputs
but you're kinda saying the opposite by adding that comment on those lines. Probably my fault for putting everything in the same place
Will be fixed
