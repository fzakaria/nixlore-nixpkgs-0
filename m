From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grub: add setting keepBootedSystemEntry
Date: Sun, 24 May 2026 20:30:41 +0000
Message-ID: <487895.rc3295260983@nixpkgs.nixlore.dev>
In-Reply-To: <487895.patch.4ef3dbb810e8@nixpkgs.nixlore.dev>
References: <487895@nixpkgs.nixlore.dev> <487895.patch.4ef3dbb810e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487895#discussion_r3295260983
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
> @@ -641,6 +642,20 @@ in
> [...]
>        };
>  
> +      keepBootedSystemEntry = mkOption {
> +        default = false;
> +        type = types.bool;
> +        description = ''
> +          Whether to include the currently booted system (from `/run/booted-system`) as a
> +          in the GRUB menu. This ensures that a system known to have booted successfully is

Missing a word here ("as a in the GRUB menu")
