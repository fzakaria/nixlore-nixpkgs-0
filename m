From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lix: Apply upstream patch to raise functional2 test timeout
Date: Thu, 18 Jun 2026 16:39:31 +0000
Message-ID: <532989.c4744142820@nixpkgs.nixlore.dev>
In-Reply-To: <532989@nixpkgs.nixlore.dev>
References: <532989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532989#issuecomment-4744142820
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 532989`
Commit: `823388bc9eda3d61e4c4b4fb74a7d688f316be3a`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- lixStatic

  :white_check_mark: 45 packages built:

- lix (lixPackageSets.lix_2_94.lix)
- lixPackageSets.git.colmena
- lixPackageSets.git.lix
- lixPackageSets.git.nil
- lixPackageSets.git.nix-direnv
- lixPackageSets.git.nix-du
- lixPackageSets.git.nix-eval-jobs
- lixPackageSets.git.nix-fast-build
- lixPackageSets.git.nix-init
- lixPackageSets.git.nix-serve-ng
- lixPackageSets.git.nix-update
- lixPackageSets.git.nixos-anywhere
- lixPackageSets.git.nixos-rebuild-ng
- lixPackageSets.git.nixpkgs-review
- lixPackageSets.git.nixpkgs-reviewFull
- lixPackageSets.git.nurl
- lixPackageSets.latest.colmena
- lixPackageSets.latest.lix
- lixPackageSets.latest.nil
- lixPackageSets.latest.nix-direnv
- lixPackageSets.latest.nix-du
- lixPackageSets.latest.nix-eval-jobs
- lixPackageSets.latest.nix-fast-build
- lixPackageSets.latest.nix-init
- lixPackageSets.latest.nix-serve-ng
- lixPackageSets.latest.nix-update
- lixPackageSets.latest.nixos-anywhere
- lixPackageSets.latest.nixos-rebuild-ng
- lixPackageSets.latest.nixpkgs-review
- lixPackageSets.latest.nixpkgs-reviewFull
- lixPackageSets.latest.nurl
- lixPackageSets.lix_2_94.colmena
- lixPackageSets.lix_2_94.nil
- lixPackageSets.lix_2_94.nix-direnv
- lixPackageSets.lix_2_94.nix-du
- lixPackageSets.lix_2_94.nix-eval-jobs
- lixPackageSets.lix_2_94.nix-fast-build
- lixPackageSets.lix_2_94.nix-init
- lixPackageSets.lix_2_94.nix-serve-ng
- lixPackageSets.lix_2_94.nix-update
- lixPackageSets.lix_2_94.nixos-anywhere
- lixPackageSets.lix_2_94.nixos-rebuild-ng
- lixPackageSets.lix_2_94.nixpkgs-review
- lixPackageSets.lix_2_94.nixpkgs-reviewFull
- lixPackageSets.lix_2_94.nurl

---

I don't see how the build failure could be related to this effectively no-op change, but just in case it's interesting: [rcms95k6141rjz11dcfk86avdy4qz45z-lix-2.94.2.drv.log](https://github.com/user-attachments/files/29103423/rcms95k6141rjz11dcfk86avdy4qz45z-lix-2.94.2.drv.log)
