From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-25.11] linuxPackages.bcachefs: allow kernel 7.0; bcachefs-tools: 1.36.1 -> 1.37.4
Date: Thu, 16 Apr 2026 07:55:41 +0000
Message-ID: <510522.c4258318466@nixpkgs.nixlore.dev>
In-Reply-To: <510522@nixpkgs.nixlore.dev>
References: <510522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510522#issuecomment-4258318466
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes eval at least, e.g.
```bash
nix eval -f nixos/release.nix iso_graphical.x86_64-linux.drvPath
```

```
error: Package ‘bcachefs-7.0-1.36.1’ in nixpkgs/pkgs/by-name/bc/bcachefs-tools/kernel-module.nix:37 is marked as broken, refusing to evaluate.
```
