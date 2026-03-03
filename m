From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Tue, 03 Mar 2026 14:39:54 +0000
Message-ID: <478109.rc2878662933@nixpkgs.nixlore.dev>
In-Reply-To: <478109.rc2867570799@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.rc2867570799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2878662933
X-GitHub-Login: kmein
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

Whoa, this is amazing! 😮 🚀 

I now configured nspawn containers to disable DHCP by default.
