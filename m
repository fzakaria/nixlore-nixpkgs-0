From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] celluloid: disable youtubeSupport by default
Date: Wed, 19 Nov 2025 12:07:20 +0000
Message-ID: <463121.rc2541731689@nixpkgs.nixlore.dev>
In-Reply-To: <463121.rc2541620550@nixpkgs.nixlore.dev>
References: <463121@nixpkgs.nixlore.dev> <463121.rc2541620550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463121#discussion_r2541731689
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/celluloid/package.nix b/pkgs/by-name/ce/celluloid/package.nix
> @@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
>      libGL
>      libadwaita
>      libepoxy
> -    mpv
> +    (mpv.override { inherit youtubeSupport; })

Opened another PR for this. Good idea! :+1: https://github.com/NixOS/nixpkgs/pull/463164
