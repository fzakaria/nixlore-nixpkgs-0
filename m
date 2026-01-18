From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grub2: 2.12 -> 2.14
Date: Sun, 18 Jan 2026 01:05:29 +0000
Message-ID: <481112.rc2701903840@nixpkgs.nixlore.dev>
In-Reply-To: <481112.r3674948558@nixpkgs.nixlore.dev>
References: <481112@nixpkgs.nixlore.dev> <481112.r3674948558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481112#discussion_r2701903840
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/grub/default.nix b/pkgs/tools/misc/grub/default.nix
> @@ -644,30 +173,10 @@ stdenv.mkDerivation rec {
>       sed -i "tests/util/grub-shell.in" \
>           -e's/qemu-system-i386/qemu-system-x86_64 -nodefaults/g'
>  
> -    unset CPP # setting CPP intereferes with dependency calculation
> -
> -    patchShebangs .
> +    # unset CPP # setting CPP intereferes with dependency calculation
> +    # patchShebangs .

If no longer needed, then drop.

```suggestion
```
