From: "deade1e" <deade1e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: add tor transparent proxy option
Date: Mon, 04 May 2026 14:35:10 +0000
Message-ID: <515904.rc3182293009@nixpkgs.nixlore.dev>
In-Reply-To: <515904.rc3177417101@nixpkgs.nixlore.dev>
References: <515904@nixpkgs.nixlore.dev> <515904.rc3177417101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515904#discussion_r3182293009
X-GitHub-Login: deade1e
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/networking/tor.nix b/nixos/tests/networking/tor.nix
> @@ -0,0 +1,35 @@
> +{ lib, ... }:
> +{
> +  name = "networking-tor";
> +  meta.maintainers = with lib.maintainers; [ deade1e ];
> +
> +  nodes = {

After experimenting, we found out that containers cannot be used
