From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] grub2: pull in more xfs patches
Date: Fri, 30 Jan 2026 11:50:54 +0000
Message-ID: <485299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485299
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pull in missing XFS patches for grub2 that fix boot issues with XFS file systems.
Bumping the patch release number of grub ensures that the bootloader files are actually installed.

FC-51697 PL-135139

I only tested that this builds, the rest can be left to our regular pre-release QA pipeline.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/485299
base-commit: c4a1ce59143df97b164444d780158111649d1224
