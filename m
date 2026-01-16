From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-25.11] k3s: update all packages
Date: Fri, 16 Jan 2026 16:51:22 +0000
Message-ID: <477410.r3671796097@nixpkgs.nixlore.dev>
In-Reply-To: <477410@nixpkgs.nixlore.dev>
References: <477410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477410#pullrequestreview-3671796097
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 477410 --additional-package nixosTests.k3s.all`
Commit: `b8e936afc0fc5b0a1de33ca32df6e1a8c775dc51`

---
### `x86_64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- k3s_1_31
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
