From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Tue, 03 Mar 2026 15:18:26 +0000
Message-ID: <478109.rc2878883792@nixpkgs.nixlore.dev>
In-Reply-To: <478109.rc2867570799@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.rc2867570799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2878883792
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-test-driver/containers.nix b/nixos/tests/nixos-test-driver/containers.nix
> @@ -0,0 +1,82 @@
> [...]
> +  containers = {
> +    c1 = {
> +      networking.firewall.enable = false;
> +      virtualisation.vlans = [ 1 ];
> +    };
> +    c2 = {
> +      networking.firewall.enable = false;
> +      virtualisation.vlans = [ 2 ];

Ooh you're gonna have to teach me how you figured this out, @Ma27! I spent more time than I care to admit poking around with systemd-analyze before giving up on this.
