From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rke2: update all packages
Date: Thu, 27 Nov 2025 18:41:43 +0000
Message-ID: <465396.r3516646267@nixpkgs.nixlore.dev>
In-Reply-To: <465396@nixpkgs.nixlore.dev>
References: <465396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465396#pullrequestreview-3516646267
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

All tests pass for me as well.

About 1.31, RKE2 follows upstream K8s' release schedule and 1.31 is [properly deprecated](https://kubernetes.io/releases/patch-releases/#non-active-branch-history) as of 2025-11-11, so we should also recreate/reopen #458671 & #458669 once this gets merged & backported.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 465396 --additional-package nixosTests.rke2.singleNode --additional-package nixosTests.rke2.multiNode`
Commit: `6a160b6a3288b44212d335378966f0e85c2c246e`

---
### `x86_64-linux`

  :white_check_mark: 8 tests built:

- nixosTests.rke2.multiNode.rke2 (nixosTests.rke2.multiNode.rke2_1_33, nixosTests.rke2.multiNode.rke2_stable)
- nixosTests.rke2.multiNode.rke2_1_31
- nixosTests.rke2.multiNode.rke2_1_32
- nixosTests.rke2.multiNode.rke2_1_34 (nixosTests.rke2.multiNode.rke2_latest)
- nixosTests.rke2.singleNode.rke2 (nixosTests.rke2.singleNode.rke2_1_33, nixosTests.rke2.singleNode.rke2_stable)
- nixosTests.rke2.singleNode.rke2_1_31
- nixosTests.rke2.singleNode.rke2_1_32
- nixosTests.rke2.singleNode.rke2_1_34 (nixosTests.rke2.singleNode.rke2_latest)

  :white_check_mark: 4 packages built:

- rke2 (rke2_1_33, rke2_stable)
- rke2_1_31
- rke2_1_32
- rke2_1_34 (rke2_latest)

Reviewed-by: maevii <maevii@users.noreply.github.com>
