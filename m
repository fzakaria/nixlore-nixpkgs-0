From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wayvr: init at 26.1.2
Date: Sun, 11 Jan 2026 21:50:08 +0000
Message-ID: <478553.rc2680358244@nixpkgs.nixlore.dev>
In-Reply-To: <478553.rc2680230035@nixpkgs.nixlore.dev>
References: <478553@nixpkgs.nixlore.dev> <478553.rc2680230035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478553#discussion_r2680358244
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wayvr/package.nix b/pkgs/by-name/wa/wayvr/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +  pkg-config,
> +  procps,
> +  pulseaudio,
> +  rustPlatform,
> +  shaderc,
> +  testers,
> +  wayvr,
> +  withOpenVR ? true,

For future reference: I proposed this PR so we can have this on the Steam Frame in the future :D
https://github.com/galister/ovr_overlay_oyasumi/pull/5/
