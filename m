From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-26.05] k3s: update all packages
Date: Wed, 12 Aug 2026 20:20:49 +0000
Message-ID: <552022.r4920791490@nixpkgs.nixlore.dev>
In-Reply-To: <552022@nixpkgs.nixlore.dev>
References: <552022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552022#pullrequestreview-4920791490
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 552022 --additional-package nixosTests.k3s.all`
Commit: `e13f45be5fbf6b11111aa64573f4aa116048c470`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 20 tests built:

- nixosTests.k3s.all.auto-deploy-k3s_1_33
- nixosTests.k3s.all.auto-deploy-k3s_1_34
- nixosTests.k3s.all.auto-deploy-k3s_1_35
- nixosTests.k3s.all.auto-deploy-k3s_1_36
- nixosTests.k3s.all.configuration-k3s_1_33
- nixosTests.k3s.all.configuration-k3s_1_34
- nixosTests.k3s.all.configuration-k3s_1_35
- nixosTests.k3s.all.configuration-k3s_1_36
- nixosTests.k3s.all.etcd-k3s_1_33
- nixosTests.k3s.all.etcd-k3s_1_34
- nixosTests.k3s.all.etcd-k3s_1_35
- nixosTests.k3s.all.etcd-k3s_1_36
- nixosTests.k3s.all.multi-node-k3s_1_33
- nixosTests.k3s.all.multi-node-k3s_1_34
- nixosTests.k3s.all.multi-node-k3s_1_35
- nixosTests.k3s.all.multi-node-k3s_1_36
- nixosTests.k3s.all.single-node-k3s_1_33
- nixosTests.k3s.all.single-node-k3s_1_34
- nixosTests.k3s.all.single-node-k3s_1_35
- nixosTests.k3s.all.single-node-k3s_1_36

  :white_check_mark: 4 packages built:

- k3s (k3s_1_35)
- k3s_1_33
- k3s_1_34
- k3s_1_36

Reviewed-by: rorosen <rorosen@users.noreply.github.com>
