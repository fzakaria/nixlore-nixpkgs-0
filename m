From: "brutalsam96" <brutalsam96@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: add expandGenerations and extraEntriesPosition options
Date: Sun, 29 Nov 2026 21:49:11 +0000
Message-ID: <594651.rc4733331644@nixpkgs.nixlore.dev>
In-Reply-To: <594651.rc4731116002@nixpkgs.nixlore.dev>
References: <594651@nixpkgs.nixlore.dev> <594651.rc4731116002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594651#discussion_r4733331644
X-GitHub-Login: brutalsam96
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine.nix b/nixos/modules/system/boot/loader/limine/limine.nix
> @@ -150,6 +152,36 @@ in
> [...]
> +      default = "end";
> +      type = lib.types.enum [
> +        "end"
> +        "beforeGenerations"
> +      ];
> +      example = "beforeGenerations";
> +      description = ''
> +        Where [](#opt-boot.loader.limine.extraEntries) are placed in the boot menu.

Fixed it
