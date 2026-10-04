From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: recommend formatting ext4 disks with a lower bytes-per-inode ratio
Date: Sun, 04 Oct 2026 18:31:40 +0000
Message-ID: <566013.rc4178807456@nixpkgs.nixlore.dev>
In-Reply-To: <566013.rc4178168427@nixpkgs.nixlore.dev>
References: <566013@nixpkgs.nixlore.dev> <566013.rc4178168427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566013#discussion_r4178807456
X-GitHub-Login: herbetom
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

Yes, that does sound better. But not sure how much i want to blow up this PR. 😅

And just as a quick mention that it isn't overlocked: Down below is also a summary of all the commands: https://nixos.org/manual/nixos/stable/#sec-installation-manual-summary
