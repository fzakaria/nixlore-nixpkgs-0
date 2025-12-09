From: "tetov" <tetov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/karakeep: add nixosTest
Date: Tue, 09 Dec 2025 14:49:38 +0000
Message-ID: <469254.rc2602997682@nixpkgs.nixlore.dev>
In-Reply-To: <469254.rc2602704806@nixpkgs.nixlore.dev>
References: <469254@nixpkgs.nixlore.dev> <469254.rc2602704806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469254#discussion_r2602997682
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/karakeep.nix b/nixos/tests/web-apps/karakeep.nix
> @@ -0,0 +1,39 @@
> [...]
> +  name = "karakeep";
> +  meta.maintainers = with lib.maintainers; [ tetov ];
> +
> +  nodes = {
> +    ${host} =
> +      { config, pkgs, ... }:
> +      {
> +        networking.firewall.allowedTCPPorts = [ port ];

I was troubleshooting host and port settings at the time. Not relevant anymore, so I'll use one machine instead. Thanks!
