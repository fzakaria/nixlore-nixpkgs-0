From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] miniupnpd: require nftables, drop iptables support
Date: Thu, 26 Nov 2026 03:21:17 +0000
Message-ID: <566944.rc4703525484@nixpkgs.nixlore.dev>
In-Reply-To: <566944@nixpkgs.nixlore.dev>
References: <566944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566944#discussion_r4703525484
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -236,6 +236,9 @@
>  - [`services.litellm`](#opt-services.litellm.enable) fails to start without a master key since `litellm` 1.104.0, which refuses to serve unauthenticated requests.
>    Set `LITELLM_MASTER_KEY` through [](#opt-services.litellm.environmentFile).
>  
> +- `services.miniupnpd` now requires the nftables firewall. Configurations using

I guess this won't get into 26.11 anymore. Can you rebase and add to `rl-2705.section.md` instead?
