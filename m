From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Sun, 08 Mar 2026 23:11:17 +0000
Message-ID: <478109.rc2902575507@nixpkgs.nixlore.dev>
In-Reply-To: <478109.rc2867570799@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.rc2867570799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2902575507
X-GitHub-Login: Ma27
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

> Ooh you're gonna have to teach me how you figured this out, @Ma27! I spent more time than I care to admit poking around with systemd-analyze before giving up on this.

To be fair, when I saw the timing, I knew pretty much what was happening since I've seen this problem in other, statically environments before.

It's just that the last times I checked out the branch, started a few tests and went over to the code-review, so I never noticed before hoiw much time this actually takes :joy:
