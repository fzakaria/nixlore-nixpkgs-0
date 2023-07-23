From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: rebuild less derivations on nixpkgs/config hash changes.
Date: Sun, 23 Jul 2023 22:13:31 +0000
Message-ID: <238557.rc1271566455@nixpkgs.nixlore.dev>
In-Reply-To: <238557.patch.930af89577aa@nixpkgs.nixlore.dev>
References: <238557@nixpkgs.nixlore.dev> <238557.patch.930af89577aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238557#discussion_r1271566455
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
> @@ -10,236 +10,292 @@ let
> [...]
> -        Use at your own risk!
> -
> -        Note that this string gets spliced into a Perl script. The perl
> -        variable `$bootLoaderConfig` can be used to
> -        splice in the boot loader configuration.
> +        Disable nixos-rebuild, nixos-generate-config, nixos-installer
> +        and other NixOS tools. This is useful to shrink embedded,
> +        read-only systems which are not expected to be rebuild or

```suggestion
        read-only systems which are not expected to be rebuilt or
```
