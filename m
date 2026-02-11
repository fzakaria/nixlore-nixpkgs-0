From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fancy-cat: 0.4.0 -> 0.6.0
Date: Wed, 11 Feb 2026 15:50:36 +0000
Message-ID: <489405.rc2794050923@nixpkgs.nixlore.dev>
In-Reply-To: <489405.patch.7b50fe2d5fc8@nixpkgs.nixlore.dev>
References: <489405@nixpkgs.nixlore.dev> <489405.patch.7b50fe2d5fc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489405#discussion_r2794050923
X-GitHub-Login: NobbZ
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

Seeing those in `buildInputs` feels wrong.

They very likely belong into `nativeBuildInputs`-
