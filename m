From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tor: test: Build out a private Tor network to make test end-to-end
Date: Sun, 15 Mar 2026 10:57:35 +0000
Message-ID: <498207.rc2936590470@nixpkgs.nixlore.dev>
In-Reply-To: <498207.rc2935811597@nixpkgs.nixlore.dev>
References: <498207@nixpkgs.nixlore.dev> <498207.rc2935811597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498207#discussion_r2936590470
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/tor.nix b/nixos/tests/tor.nix
> @@ -1,30 +1,467 @@
> [...]
> +  mkDANode = name: {
> +    networking.firewall.allowedTCPPorts = [
> +      80
> +      9001
> +    ];
> +
> +    environment.systemPackages = [ pkgs.nyx ];
> +

This was left-over from when I was interactively running the tests to debug things.
