From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-26.05] k3s: update all packages
Date: Fri, 25 Sep 2026 12:33:53 +0000
Message-ID: <563699.r5317646651@nixpkgs.nixlore.dev>
In-Reply-To: <563699@nixpkgs.nixlore.dev>
References: <563699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563699#pullrequestreview-5317646651
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 563699 --additional-package nixosTests.k3s.all`
Commit: `94683391a141da75d37f512409fcc844517c7b20`

---
### `x86_64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- k3s_1_33
- nixosTests.k3s.all.auto-deploy-k3s_1_33
- nixosTests.k3s.all.configuration-k3s_1_33
- nixosTests.k3s.all.etcd-k3s_1_33
- nixosTests.k3s.all.multi-node-k3s_1_33
- nixosTests.k3s.all.single-node-k3s_1_33

  :white_check_mark: 15 tests built:

- nixosTests.k3s.all.auto-deploy-k3s_1_34
- nixosTests.k3s.all.auto-deploy-k3s_1_35
- nixosTests.k3s.all.auto-deploy-k3s_1_36
- nixosTests.k3s.all.configuration-k3s_1_34
- nixosTests.k3s.all.configuration-k3s_1_35
- nixosTests.k3s.all.configuration-k3s_1_36
- nixosTests.k3s.all.etcd-k3s_1_34
- nixosTests.k3s.all.etcd-k3s_1_35
- nixosTests.k3s.all.etcd-k3s_1_36
- nixosTests.k3s.all.multi-node-k3s_1_34
- nixosTests.k3s.all.multi-node-k3s_1_35
- nixosTests.k3s.all.multi-node-k3s_1_36
- nixosTests.k3s.all.single-node-k3s_1_34
- nixosTests.k3s.all.single-node-k3s_1_35
- nixosTests.k3s.all.single-node-k3s_1_36

  :white_check_mark: 3 packages built:

- k3s (k3s_1_35)
- k3s_1_34
- k3s_1_36

Reviewed-by: maevii <maevii@users.noreply.github.com>
