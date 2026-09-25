From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.05] rke2: update all packages
Date: Fri, 25 Sep 2026 22:12:05 +0000
Message-ID: <563729.r5323194978@nixpkgs.nixlore.dev>
In-Reply-To: <563729@nixpkgs.nixlore.dev>
References: <563729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563729#pullrequestreview-5323194978
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Fair enough, I don't really think we need to backport it at this point either. Just wanted to bring attention to it in case you missed it somehow.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 563729 --additional-package nixosTests.rke2.all`
Commit: `09578dbf2e57558ed2b4cff9766e2496e5753f5b`

---
### `x86_64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- nixosTests.rke2.all.auto-deploy-rke2_1_33
- nixosTests.rke2.all.configuration-rke2_1_33
- nixosTests.rke2.all.etcd-rke2_1_33
- nixosTests.rke2.all.multi-node-rke2_1_33
- nixosTests.rke2.all.single-node-rke2_1_33
- rke2_1_33

  :white_check_mark: 10 tests built:

- nixosTests.rke2.all.auto-deploy-rke2_1_34
- nixosTests.rke2.all.auto-deploy-rke2_1_35
- nixosTests.rke2.all.configuration-rke2_1_34
- nixosTests.rke2.all.configuration-rke2_1_35
- nixosTests.rke2.all.etcd-rke2_1_34
- nixosTests.rke2.all.etcd-rke2_1_35
- nixosTests.rke2.all.multi-node-rke2_1_34
- nixosTests.rke2.all.multi-node-rke2_1_35
- nixosTests.rke2.all.single-node-rke2_1_34
- nixosTests.rke2.all.single-node-rke2_1_35

  :white_check_mark: 2 packages built:

- rke2 (rke2_1_34, rke2_stable)
- rke2_1_35 (rke2_latest)

Reviewed-by: maevii <maevii@users.noreply.github.com>
