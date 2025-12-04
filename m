From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualbox-guest: Allow using in-tree kernel modules
Date: Thu, 04 Dec 2025 17:20:12 +0000
Message-ID: <466002.rc2589933725@nixpkgs.nixlore.dev>
In-Reply-To: <466002.rc2589633342@nixpkgs.nixlore.dev>
References: <466002@nixpkgs.nixlore.dev> <466002.rc2589633342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466002#discussion_r2589933725
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/virtualbox-guest.nix b/nixos/modules/virtualisation/virtualbox-guest.nix
> @@ -95,6 +95,12 @@ in
>        type = lib.types.bool;
>        description = "Whether to load vboxsf";
>      };
> +
> +    use3rdPartyModules = lib.mkOption {
> +      default = true;
> +      type = lib.types.bool;
> +      description = "Whether to use the 3rd party kernel modules instead of the ones shipped with the kernel.";

Done.
