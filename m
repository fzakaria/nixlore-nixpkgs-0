From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scx-loader: 1.1.3 -> 1.2.0
Date: Mon, 30 Nov 2026 01:12:21 +0000
Message-ID: <595076.rc4734096064@nixpkgs.nixlore.dev>
In-Reply-To: <595076.rc4732394981@nixpkgs.nixlore.dev>
References: <595076@nixpkgs.nixlore.dev> <595076.rc4732394981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595076#discussion_r4734096064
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

I think I can make them work. I'll open a new PR for my work soon.
