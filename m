From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Allow to pass extra initrd archives to the bootloader
Date: Wed, 24 Jun 2026 14:33:40 +0000
Message-ID: <534265.rc3467906822@nixpkgs.nixlore.dev>
In-Reply-To: <534265.r4563156110@nixpkgs.nixlore.dev>
References: <534265@nixpkgs.nixlore.dev> <534265.r4563156110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534265#discussion_r3467906822
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/multi-initrd.nix b/nixos/modules/system/boot/multi-initrd.nix
> @@ -0,0 +1,21 @@
> +{ config, lib, ... }:
> +{
> +  options.system.boot.additionalInitrd = {

There's still a bit of inconsistent naming, we have additionalInitrd in the NixOS option name, `multi-initrd.nix` in this file name, and `extraInitrd` in most bootloader builders.

We should agree on one name, and then align these all.
