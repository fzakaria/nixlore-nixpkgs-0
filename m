From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware/facter: better NVIDIA defaults
Date: Thu, 12 Mar 2026 07:53:48 +0000
Message-ID: <498195.rc2922887641@nixpkgs.nixlore.dev>
In-Reply-To: <498195.rc2922712167@nixpkgs.nixlore.dev>
References: <498195@nixpkgs.nixlore.dev> <498195.rc2922712167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498195#discussion_r2922887641
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/facter/graphics/nvidia.nix b/nixos/modules/hardware/facter/graphics/nvidia.nix
> @@ -0,0 +1,24 @@
> +{ lib, config, ... }:
> +let
> +  cfg = config.hardware.facter.detected.graphics.nvidia;
> +in
> +{
> +  options.hardware.facter.detected.graphics = {

I was planning on that after this and https://github.com/NixOS/nixpkgs/pull/498208 get merged.
