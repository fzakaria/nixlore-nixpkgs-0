From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/incus: fix incus containers being wrongly restarted on package update whilst softDaemonRestart is set
Date: Wed, 08 Jul 2026 09:04:28 +0000
Message-ID: <539440.c4913154479@nixpkgs.nixlore.dev>
In-Reply-To: <539440@nixpkgs.nixlore.dev>
References: <539440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539440#issuecomment-4913154479
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 539440 --additional-package nixosTests.incus`
Commit: `2e947118ea6e9cf5c65c6feb6f1573a2d10d122a`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 8 tests built:

- nixosTests.incus.all
- nixosTests.incus.channel
- nixosTests.incus.container
- nixosTests.incus.lvm
- nixosTests.incus.openvswitch
- nixosTests.incus.ui
- nixosTests.incus.virtual-machine
- nixosTests.incus.zfs
