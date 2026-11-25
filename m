From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] doc: general cleanup to release notes
Date: Wed, 25 Nov 2026 21:42:30 +0000
Message-ID: <593045.rc4701206093@nixpkgs.nixlore.dev>
In-Reply-To: <593045.patch.b7f94539f15c@nixpkgs.nixlore.dev>
References: <593045@nixpkgs.nixlore.dev> <593045.patch.b7f94539f15c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593045#discussion_r4701206093
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -83,9 +93,9 @@
>  - [dufs](https://github.com/sigoden/dufs), a file server with WebDAV support,
>    is available through [services.dufs](#opt-services.dufs.enable).
>  
> -- [btrfs-heatmap](https://github.com/knorrie/btrfs-heatmap), setcap wrapper for `btrfs-heatmap` package, a visualizer of how a btrfs filesystem is using the underlying disk space of the block devices. Available as [programs.btrfs-heatmap](#opt-programs.btrfs-heatmap.enable)
> +- [btrfs-heatmap](https://github.com/knorrie/btrfs-heatmap), a setcap wrapper for the `btrfs-heatmap` package, which visualizes how a Btrfs filesystem uses the underlying block devices. Available as [programs.btrfs-heatmap](#opt-programs.btrfs-heatmap.enable).
>  
> -- [compsize](https://github.com/kilobyte/compsize), setcap wrapper for `compsize` package, a cli utility to to inspect compression type/ratio on BTRFS filesystems. Available as [programs.compsize](#opt-programs.compsize.enable)
> +- [compsize](https://github.com/kilobyte/compsize), a setcap wrapper for the `compsize` package, a CLI utility to inspect compression types and ratios on Btrfs filesystems. Available as [programs.compsize](#opt-programs.compsize.enable).

```suggestion
- [compsize](https://github.com/kilobyte/compsize), a setcap wrapper for the `compsize` package, which is a CLI utility to inspect compression types and ratios on Btrfs filesystems. Available as [programs.compsize](#opt-programs.compsize.enable).
```
It took me a second to understand what this was saying.
