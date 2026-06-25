From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Allow to pass extra initrd archives to the bootloader
Date: Thu, 25 Jun 2026 21:17:42 +0000
Message-ID: <534265.rc3477737305@nixpkgs.nixlore.dev>
In-Reply-To: <534265.rc3467921186@nixpkgs.nixlore.dev>
References: <534265@nixpkgs.nixlore.dev> <534265.rc3467921186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534265#discussion_r3477737305
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine.nix b/nixos/modules/system/boot/loader/limine/limine.nix
> @@ -205,6 +205,17 @@ in
>        '';
>      };
>  
> +    extraInstallCommands = lib.mkOption {

Done
