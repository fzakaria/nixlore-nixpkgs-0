From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: add option to set shared directory cache policy
Date: Thu, 17 Sep 2026 08:50:58 +0000
Message-ID: <563922.rc4034900807@nixpkgs.nixlore.dev>
In-Reply-To: <563922.rc4029635975@nixpkgs.nixlore.dev>
References: <563922@nixpkgs.nixlore.dev> <563922.rc4029635975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563922#discussion_r4034900807
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -585,6 +585,25 @@ in
>            options.writable = lib.mkEnableOption "" // {
>              description = "Whether the directory is writable on the host and guest.";
>            };
> +          options.cache = mkOption {

I still find this very niche and we're tacking on more stuff to a module that already does too many things but I'm fine with this option. Remove the warning (and the respective commit which currently makes CI fail) and let's merge it.
