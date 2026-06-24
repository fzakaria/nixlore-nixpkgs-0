From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Allow to pass extra initrd archives to the bootloader
Date: Wed, 24 Jun 2026 14:35:42 +0000
Message-ID: <534265.rc3467921186@nixpkgs.nixlore.dev>
In-Reply-To: <534265.patch.5640e1f935ce@nixpkgs.nixlore.dev>
References: <534265@nixpkgs.nixlore.dev> <534265.patch.5640e1f935ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534265#discussion_r3467921186
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine.nix b/nixos/modules/system/boot/loader/limine/limine.nix
> @@ -205,6 +205,17 @@ in
>        '';
>      };
>  
> +    extraInstallCommands = lib.mkOption {

This should probably be a separate commit.
