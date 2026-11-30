From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scx-loader: 1.1.3 -> 1.2.0
Date: Mon, 30 Nov 2026 02:28:54 +0000
Message-ID: <595076.rc4734420420@nixpkgs.nixlore.dev>
In-Reply-To: <595076.rc4732394981@nixpkgs.nixlore.dev>
References: <595076@nixpkgs.nixlore.dev> <595076.rc4732394981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595076#discussion_r4734420420
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/scx-loader.nix b/nixos/tests/scx-loader.nix
> @@ -16,15 +16,19 @@
> [...]
>        p2dq.configuration.services.scx-loader.config.default_sched = "scx_p2dq";
>        pandemonium.configuration.services.scx-loader.config.default_sched = "scx_pandemonium";
> -      rustland.configuration.services.scx-loader.config.default_sched = "scx_rustland";
> +      rburst.configuration.services.scx-loader.config.default_sched = "scx_rburst";
> +      reevdf.configuration.services.scx-loader.config.default_sched = "scx_reevdf";
> +      rlocal.configuration.services.scx-loader.config.default_sched = "scx_rlocal";
>        rusty.configuration.services.scx-loader.config.default_sched = "scx_rusty";
> +      rvtime.configuration.services.scx-loader.config.default_sched = "scx_rvtime";

#595321
