From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Fri, 23 Jan 2026 11:42:17 +0000
Message-ID: <478109.rc2720870743@nixpkgs.nixlore.dev>
In-Reply-To: <478109.rc2701262271@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.rc2701262271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2720870743
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/test-containers-bittorrent.nix b/nixos/tests/test-containers-bittorrent.nix
> @@ -0,0 +1,210 @@
> [...]
> +
> +  testScript =
> +    { containers, ... }:
> +    ''
> +      start_all()
> +
> +      # Wait for network and miniupnpd.
> +      router.systemctl("start network-online.target")

Ah, you're right.
