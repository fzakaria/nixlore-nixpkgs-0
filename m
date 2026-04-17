From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_[Backport_release-25.11]_nixos/all-hardware.nix?= =?utf-8?q?:_conditionally_enable_module_aliases_removed_i=E2=80=A6?=
Date: Fri, 17 Apr 2026 12:44:35 +0000
Message-ID: <510886.c4268070572@nixpkgs.nixlore.dev>
In-Reply-To: <510886@nixpkgs.nixlore.dev>
References: <510886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510886#issuecomment-4268070572
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this the big ISO fails to build, e.g. test:
```bash
nix build -f nixos/release.nix iso_graphical.x86_64-linux
```
