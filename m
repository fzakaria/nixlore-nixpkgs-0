From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] celluloid: disable youtubeSupport by default
Date: Wed, 19 Nov 2025 11:32:26 +0000
Message-ID: <463121.rc2541620550@nixpkgs.nixlore.dev>
In-Reply-To: <463121.patch.9571e829011d@nixpkgs.nixlore.dev>
References: <463121@nixpkgs.nixlore.dev> <463121.patch.9571e829011d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463121#discussion_r2541620550
X-GitHub-Login: Aleksanaa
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

I think even `mpv-unwrapped` would work correctly here, and maybe that's intended (as it's using mpv's libraries)
