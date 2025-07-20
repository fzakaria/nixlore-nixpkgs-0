From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-papirus-folders: 0-unstable-2023-08-02 -> 0-unstable-2024-08-06
Date: Sun, 20 Jul 2025 19:07:12 +0000
Message-ID: <426978.rc2217921935@nixpkgs.nixlore.dev>
In-Reply-To: <426978.patch.e06e3d5d137b@nixpkgs.nixlore.dev>
References: <426978@nixpkgs.nixlore.dev> <426978.patch.e06e3d5d137b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426978#discussion_r2217921935
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catppuccin-papirus-folders/package.nix b/pkgs/by-name/ca/catppuccin-papirus-folders/package.nix

As per the [general commit conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions) and [pkgs commit conventions](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions), can you reword the commit to something like:

```
catppuccin-papirus-folders: 2023-08-02 -> 2024-08-06

From https://github.com/catppuccin/papirus-folders/commit/fcf96737fffc343a1bf129732c37d19f2d77fa5c
To https://github.com/catppuccin/papirus-folders/commit/f83671d17ea67e335b34f8028a7e6d78bca735d7

The most important change is the removal of the `papirus-folders` script from upstream.

Upstream now says “fetch it from papirus-folders.”
```

If there is a changelog, ideally we'd also link to it.
