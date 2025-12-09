From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/karakeep: add nixosTest
Date: Tue, 09 Dec 2025 13:36:11 +0000
Message-ID: <469254.rc2602704806@nixpkgs.nixlore.dev>
In-Reply-To: <469254.patch.78317fba968d@nixpkgs.nixlore.dev>
References: <469254@nixpkgs.nixlore.dev> <469254.patch.78317fba968d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469254#discussion_r2602704806
X-GitHub-Login: Aleksanaa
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

Why don't you just start one machine to save some resources?
