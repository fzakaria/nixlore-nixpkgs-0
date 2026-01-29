From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dragonfly-reverb: cleanup; add build options; disable vst2; add mrtnvgr to maintainers
Date: Thu, 29 Jan 2026 11:14:05 +0000
Message-ID: <471715.rc2741135222@nixpkgs.nixlore.dev>
In-Reply-To: <471715.rc2739961074@nixpkgs.nixlore.dev>
References: <471715@nixpkgs.nixlore.dev> <471715.rc2739961074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471715#discussion_r2741135222
X-GitHub-Login: SigmaSquadron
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

sure.
