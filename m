From: "MrQubo" <MrQubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tmp: add setting `boot.tmp.perUser`
Date: Wed, 04 Nov 2026 00:03:13 +0000
Message-ID: <572933.rc4461949360@nixpkgs.nixlore.dev>
In-Reply-To: <572933.rc4454386113@nixpkgs.nixlore.dev>
References: <572933@nixpkgs.nixlore.dev> <572933.rc4454386113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572933#discussion_r4461949360
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/tmp.nix b/nixos/modules/system/boot/tmp.nix
> @@ -60,10 +65,43 @@ in
>            :::
>          '';
>        };
> +
> +      perUser = lib.mkOption {
> +        type = lib.types.bool;
> +        default = false;
> +        description = ''

I was just lazy and copied that from https://packages.debian.org/en/stable/admin/libpam-tmpdir. I probably should have disclosed that in my PR, sorry.

I'll try and rewrite it whole.
