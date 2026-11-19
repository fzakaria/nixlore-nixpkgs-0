From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udev: Add `rules` attrset option
Date: Thu, 19 Nov 2026 13:28:44 +0000
Message-ID: <589625.rc4629389838@nixpkgs.nixlore.dev>
In-Reply-To: <589625.rc4629247887@nixpkgs.nixlore.dev>
References: <589625@nixpkgs.nixlore.dev> <589625.rc4629247887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589625#discussion_r4629389838
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
> @@ -266,6 +262,27 @@ in
>          '';
>        };
>  
> +      rules = lib.mkOption {
> +        default = {

If you insist on the global rules change and want to make me a little happy at least, do it in two commits.

As long as the deprecation happens in the same commit as flipping over all the old options, it'll be consistent, but the PR will be *much* easier to read, and I won't miss test cases again.

You could even raise it in a separate PR so we can bikeshed about deprecation seperately from adding this useful new option.
