From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/dnscache: run under systemd natively without mutable state
Date: Fri, 16 Oct 2026 01:42:08 +0000
Message-ID: <574229.rc4290032490@nixpkgs.nixlore.dev>
In-Reply-To: <574229.rc4289909410@nixpkgs.nixlore.dev>
References: <574229@nixpkgs.nixlore.dev> <574229.rc4289909410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574229#discussion_r4290032490
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/dnscache.nix b/nixos/tests/dnscache.nix
> @@ -0,0 +1,35 @@
> +{ ... }:
> +{
> +  name = "dnscache";
> +
> +  # Run local authoritative server (tinydns) and point dnscache at it. tinydns
> +  # listens on 127.0.0.2, dnscache on 127.0.0.1, so they share port 53 on
> +  # distinct loopback addresses.

Sure, I'll do it.
