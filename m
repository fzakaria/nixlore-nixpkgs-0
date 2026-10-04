From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: recommend formatting ext4 disks with a lower bytes-per-inode ratio
Date: Sun, 04 Oct 2026 15:01:48 +0000
Message-ID: <566013.rc4178168427@nixpkgs.nixlore.dev>
In-Reply-To: <566013.patch.e57f7f9d829e@nixpkgs.nixlore.dev>
References: <566013@nixpkgs.nixlore.dev> <566013.patch.e57f7f9d829e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566013#discussion_r4178168427
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
> @@ -288,12 +288,14 @@ Once complete, you can follow with
> [...]
> -    that you assign a unique symbolic label to the file system using the
> -    option `-L label`, since this makes the file system configuration
> -    independent from device changes. For example:
> +    that you assign a unique symbolic label to the filesystem using the
> +    option `-L label`, since this makes the filesystem configuration
> +    independent of device changes. Also, since the Nix store contains a
> +    large number of small files it is recommended to lower the bytes-per-inode
> +    ratio with the `-i 8192` option. For example:

It might make sense to document the downside of this such that people can make a judgment call.

Ideally in some info/warning-box, if our set of markdown/commonmark/whatever-it-is extensions support that.
