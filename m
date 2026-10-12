From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aravis: configure updateScript for stable releases
Date: Mon, 12 Oct 2026 23:46:51 +0000
Message-ID: <573386.rc4253326397@nixpkgs.nixlore.dev>
In-Reply-To: <573386.rc4252880103@nixpkgs.nixlore.dev>
References: <573386@nixpkgs.nixlore.dev> <573386.rc4252880103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573386#discussion_r4253326397
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/aravis/package.nix b/pkgs/by-name/ar/aravis/package.nix
> @@ -84,6 +87,14 @@ stdenv.mkDerivation (finalAttrs: {
>    # needed for fakegv tests
>    __darwinAllowLocalNetworking = true;
>  
> +  # TODO remove when 0.9.x becomes the stable release

Very neat solution. Applied.
