From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: add option to set shared directory cache policy
Date: Wed, 16 Sep 2026 21:26:27 +0000
Message-ID: <563922.rc4030939182@nixpkgs.nixlore.dev>
In-Reply-To: <563922.rc4029635975@nixpkgs.nixlore.dev>
References: <563922@nixpkgs.nixlore.dev> <563922.rc4029635975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563922#discussion_r4030939182
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -585,6 +585,25 @@ in
>            options.writable = lib.mkEnableOption "" // {
>              description = "Whether the directory is writable on the host and guest.";
>            };
> +          options.cache = mkOption {

(sorry, on my phone and can't check right now) I can't even imagine how they'd be able to do that. How would you prevent the directory from being writeable on the host?
