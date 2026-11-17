From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.05] k3s: update all packages
Date: Tue, 17 Nov 2026 20:08:14 +0000
Message-ID: <589036.r5945733069@nixpkgs.nixlore.dev>
In-Reply-To: <589036@nixpkgs.nixlore.dev>
References: <589036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589036#pullrequestreview-5945733069
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks again

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 589036 --additional-package nixosTests.k3s.all`
Commit: `5ae954d2966628d76dae6db6c4e2be2eca263831`

---
### `x86_64-linux`

  ⏩ 5 packages marked as broken and skipped:

- nixosTests.k3s.all.configuration-k3s_1_33
- nixosTests.k3s.all.auto-deploy-k3s_1_33
- nixosTests.k3s.all.etcd-k3s_1_33
- nixosTests.k3s.all.multi-node-k3s_1_33
- nixosTests.k3s.all.single-node-k3s_1_33

  ✅ 15 tests built:

- nixosTests.k3s.all.auto-deploy-k3s_1_35
- nixosTests.k3s.all.configuration-k3s_1_34
- nixosTests.k3s.all.auto-deploy-k3s_1_36
- nixosTests.k3s.all.auto-deploy-k3s_1_34
- nixosTests.k3s.all.configuration-k3s_1_35
- nixosTests.k3s.all.configuration-k3s_1_36
- nixosTests.k3s.all.etcd-k3s_1_34
- nixosTests.k3s.all.etcd-k3s_1_35
- nixosTests.k3s.all.etcd-k3s_1_36
- nixosTests.k3s.all.single-node-k3s_1_34
- nixosTests.k3s.all.single-node-k3s_1_35
- nixosTests.k3s.all.multi-node-k3s_1_34
- nixosTests.k3s.all.multi-node-k3s_1_35
- nixosTests.k3s.all.multi-node-k3s_1_36
- nixosTests.k3s.all.single-node-k3s_1_36

  ✅ 3 packages built:

- k3s (k3s_1_35)
- k3s_1_34
- k3s_1_36

Reviewed-by: rorosen <rorosen@users.noreply.github.com>
