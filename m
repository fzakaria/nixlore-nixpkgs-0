From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Darwin linux-builder drop-in solution with Rosetta support
Date: Thu, 30 Jul 2026 16:09:08 +0000
Message-ID: <544193.rc3684332306@nixpkgs.nixlore.dev>
In-Reply-To: <544193.rc3652245653@nixpkgs.nixlore.dev>
References: <544193@nixpkgs.nixlore.dev> <544193.rc3652245653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544193#discussion_r3684332306
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/vm-base.nix b/nixos/modules/virtualisation/vm-base.nix
> @@ -0,0 +1,204 @@
> [...]
> +
> +let
> +  cfg = config.virtualisation;
> +in
> +{
> +  options = {
> +
> +    virtualisation.memorySize = lib.mkOption {

if we get feedback from @nikstur i would incorporate that. otherwise this could be a followup PR?
