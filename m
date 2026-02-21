From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.11] k3s: update `k3s_1_32`, `k3s_1_33` and `k3s_1_34`
Date: Sat, 21 Feb 2026 22:44:48 +0000
Message-ID: <492870.r3836163713@nixpkgs.nixlore.dev>
In-Reply-To: <492870@nixpkgs.nixlore.dev>
References: <492870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492870#pullrequestreview-3836163713
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 492870 --additional-package nixosTests.k3s.all`
Commit: `5cc066002e75cb2f969dba2b80611676505aa41c`

---
### `x86_64-linux`

  :fast_forward: 5 packages marked as broken and skipped:

- nixosTests.k3s.all.auto-deploy-k3s_1_31
- nixosTests.k3s.all.configuration-k3s_1_31
- nixosTests.k3s.all.etcd-k3s_1_31
- nixosTests.k3s.all.multi-node-k3s_1_31
- nixosTests.k3s.all.single-node-k3s_1_31

  :white_check_mark: 15 tests built:

- nixosTests.k3s.all.auto-deploy-k3s_1_32
- nixosTests.k3s.all.auto-deploy-k3s_1_33
- nixosTests.k3s.all.auto-deploy-k3s_1_34
- nixosTests.k3s.all.configuration-k3s_1_32
- nixosTests.k3s.all.configuration-k3s_1_33
- nixosTests.k3s.all.configuration-k3s_1_34
- nixosTests.k3s.all.etcd-k3s_1_32
- nixosTests.k3s.all.etcd-k3s_1_33
- nixosTests.k3s.all.etcd-k3s_1_34
- nixosTests.k3s.all.multi-node-k3s_1_32
- nixosTests.k3s.all.multi-node-k3s_1_33
- nixosTests.k3s.all.multi-node-k3s_1_34
- nixosTests.k3s.all.single-node-k3s_1_32
- nixosTests.k3s.all.single-node-k3s_1_33
- nixosTests.k3s.all.single-node-k3s_1_34

  :white_check_mark: 3 packages built:

- k3s (k3s_1_34)
- k3s_1_32
- k3s_1_33

Reviewed-by: maevii <maevii@users.noreply.github.com>
