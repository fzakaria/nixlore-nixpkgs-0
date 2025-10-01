From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs_unstable: 2.4.0-rc1 -> 2.4.0-rc2
Date: Wed, 01 Oct 2025 12:47:39 +0000
Message-ID: <447638.c3356144149@nixpkgs.nixlore.dev>
In-Reply-To: <447638@nixpkgs.nixlore.dev>
References: <447638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447638#issuecomment-3356144149
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This merge blocked `nixos-unstable-small` now.
```
$ nix build -f. zfs
[...]
substitute(): ERROR: file './cmd/zarcsummary' does not exist
```
https://hydra.nixos.org/build/308578497/nixlog/6/tail
