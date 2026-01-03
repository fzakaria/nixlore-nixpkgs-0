From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] icecast: 2.4.4 -> 2.5.0
Date: Sat, 03 Jan 2026 09:59:30 +0000
Message-ID: <475979.rc2658834775@nixpkgs.nixlore.dev>
In-Reply-To: <475979.patch.f120a508681e@nixpkgs.nixlore.dev>
References: <475979@nixpkgs.nixlore.dev> <475979.patch.f120a508681e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475979#discussion_r2658834775
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/icecast.nix b/nixos/tests/icecast.nix
> @@ -0,0 +1,27 @@
> [...]
> +  nodes.machine = {
> +    services.icecast = {
> +      enable = true;
> +      hostname = "nixos.test";
> +      admin.password = "test";
> +    };
> +    environment.enableDebugInfo = true;
> +    environment.systemPackages = with pkgs; [ gdb ];

Oops, this should go before merge.
