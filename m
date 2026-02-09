From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.11] rke2: update all packages
Date: Mon, 09 Feb 2026 12:17:09 +0000
Message-ID: <488679.r3772973063@nixpkgs.nixlore.dev>
In-Reply-To: <488679@nixpkgs.nixlore.dev>
References: <488679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488679#pullrequestreview-3772973063
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Beat me to it, thanks!

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 488679 --additional-package nixosTests.rke2.all`
Commit: `53d9e552e84b1bbbd4498614e8784d6ded79ac65`

---
### `x86_64-linux`

  :fast_forward: 5 packages marked as broken and skipped:

- nixosTests.rke2.all.auto-deploy-rke2_1_31
- nixosTests.rke2.all.configuration-rke2_1_31
- nixosTests.rke2.all.etcd-rke2_1_31
- nixosTests.rke2.all.multi-node-rke2_1_31
- nixosTests.rke2.all.single-node-rke2_1_31

  :white_check_mark: 15 tests built:

- nixosTests.rke2.all.auto-deploy-rke2_1_32
- nixosTests.rke2.all.auto-deploy-rke2_1_33
- nixosTests.rke2.all.auto-deploy-rke2_1_34
- nixosTests.rke2.all.configuration-rke2_1_32
- nixosTests.rke2.all.configuration-rke2_1_33
- nixosTests.rke2.all.configuration-rke2_1_34
- nixosTests.rke2.all.etcd-rke2_1_32
- nixosTests.rke2.all.etcd-rke2_1_33
- nixosTests.rke2.all.etcd-rke2_1_34
- nixosTests.rke2.all.multi-node-rke2_1_32
- nixosTests.rke2.all.multi-node-rke2_1_33
- nixosTests.rke2.all.multi-node-rke2_1_34
- nixosTests.rke2.all.single-node-rke2_1_32
- nixosTests.rke2.all.single-node-rke2_1_33
- nixosTests.rke2.all.single-node-rke2_1_34

  :white_check_mark: 3 packages built:

- rke2 (rke2_1_33, rke2_stable)
- rke2_1_32
- rke2_1_34 (rke2_latest)

Reviewed-by: maevii <maevii@users.noreply.github.com>
