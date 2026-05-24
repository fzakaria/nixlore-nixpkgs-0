From: "tmcl" <tmcl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grub: add setting keepBootedSystemEntry
Date: Sun, 24 May 2026 22:15:53 +0000
Message-ID: <487895.rc3295399918@nixpkgs.nixlore.dev>
In-Reply-To: <487895.rc3295260983@nixpkgs.nixlore.dev>
References: <487895@nixpkgs.nixlore.dev> <487895.rc3295260983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487895#discussion_r3295399918
X-GitHub-Login: tmcl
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

Thanks I've added "n item" and reflowed the text, and rebased it against current.
