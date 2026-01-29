From: "mrtnvgr" <mrtnvgr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dragonfly-reverb: cleanup; add build options; disable vst2; add mrtnvgr to maintainers
Date: Thu, 29 Jan 2026 08:28:19 +0000
Message-ID: <471715.rc2740495992@nixpkgs.nixlore.dev>
In-Reply-To: <471715.rc2739961074@nixpkgs.nixlore.dev>
References: <471715@nixpkgs.nixlore.dev> <471715.rc2739961074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471715#discussion_r2740495992
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/dragonfly-reverb/package.nix b/pkgs/by-name/dr/dragonfly-reverb/package.nix
> @@ -6,23 +6,42 @@
>    libGL,
>    pkg-config,
>    libx11,
> +
> +  buildStandalone ? true,
> +  buildVST3 ? true,
> +  buildLV2 ? true,
> +  buildCLAP ? true,

Adding to the [comment](https://github.com/NixOS/nixpkgs/pull/471715/changes#r2740015820), smaller plugin package sizes may be good for building an ISO for music production (like [Ubuntu Studio](https://ubuntustudio.org) or [KXStudio](https://kx.studio/)).
