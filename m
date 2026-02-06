From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-rpi: warn to drop in the future
Date: Fri, 06 Feb 2026 14:32:00 +0000
Message-ID: <477665.rc2774457636@nixpkgs.nixlore.dev>
In-Reply-To: <477665.r3763448995@nixpkgs.nixlore.dev>
References: <477665@nixpkgs.nixlore.dev> <477665.r3763448995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477665#discussion_r2774457636
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1043,12 +1043,78 @@ mapAliases {
> [...]
> +      ../os-specific/linux/kernel/linux-rpi.nix
> +      {
> +        kernelPatches = with kernelPatches; [
> +          bridge_stp_helper
> +          request_key_helper
> +        ];
> +        rpiVersion = 1;
> +      }; # Added 2026-02-04

We can still keep `linux_rpi0 = linux_rpi1;` here, no?
