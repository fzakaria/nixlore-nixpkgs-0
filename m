From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.05] rke2: update all packages
Date: Wed, 18 Nov 2026 12:32:02 +0000
Message-ID: <589851.r5956586485@nixpkgs.nixlore.dev>
In-Reply-To: <589851@nixpkgs.nixlore.dev>
References: <589851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589851#pullrequestreview-5956586485
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Very nice, all packages are up-to-date now

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 589851 --additional-package nixosTests.rke2.all`
Commit: `f0f36d06ca5e8c7225090355c647fc4c126d8f93`

---
### `x86_64-linux`

  ⏩ 6 packages marked as broken and skipped:

- nixosTests.rke2.all.configuration-rke2_1_33
- nixosTests.rke2.all.auto-deploy-rke2_1_33
- nixosTests.rke2.all.etcd-rke2_1_33
- nixosTests.rke2.all.multi-node-rke2_1_33
- nixosTests.rke2.all.single-node-rke2_1_33
- rke2_1_33

  ✅ 10 tests built:

- nixosTests.rke2.all.configuration-rke2_1_35
- nixosTests.rke2.all.configuration-rke2_1_34
- nixosTests.rke2.all.etcd-rke2_1_34
- nixosTests.rke2.all.single-node-rke2_1_34
- nixosTests.rke2.all.etcd-rke2_1_35
- nixosTests.rke2.all.single-node-rke2_1_35
- nixosTests.rke2.all.multi-node-rke2_1_34
- nixosTests.rke2.all.multi-node-rke2_1_35
- nixosTests.rke2.all.auto-deploy-rke2_1_35
- nixosTests.rke2.all.auto-deploy-rke2_1_34

  ✅ 2 packages built:

- rke2 (rke2_1_34, rke2_stable)
- rke2_1_35 (rke2_latest)

Reviewed-by: rorosen <rorosen@users.noreply.github.com>
