From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Darwin linux-builder drop-in solution with Rosetta support
Date: Sun, 26 Jul 2026 10:06:07 +0000
Message-ID: <544193.rc3652245653@nixpkgs.nixlore.dev>
In-Reply-To: <544193.patch.e7c55acd40fc@nixpkgs.nixlore.dev>
References: <544193@nixpkgs.nixlore.dev> <544193.patch.e7c55acd40fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544193#discussion_r3652245653
X-GitHub-Login: arianvp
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

cc @nikstur as you were working on a similar split-up of the vm module at BornHack
