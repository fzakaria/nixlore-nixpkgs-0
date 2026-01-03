From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] k3s: update all packages
Date: Sat, 03 Jan 2026 11:16:22 +0000
Message-ID: <476287.r3624304815@nixpkgs.nixlore.dev>
In-Reply-To: <476287@nixpkgs.nixlore.dev>
References: <476287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476287#pullrequestreview-3624304815
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tests also run fine and the builder diffs match the upstream changes. I'm not sure why we shouldn't backport the `k3s_1_34` update as well though, was there a breaking change?

Checking out to be4ee5cc75020fc3034e9f236f2227ae0129518e and attempting to build any version also fails since `containerdPackage` and all the other new attrs are empty at that point, so we probably need to backport everything at once anyway.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 476287 --additional-package nixosTests.k3s.all`
Commit: `31a116e3307dca596c4ab20a5372d8540cb6d3fd`

---
### `x86_64-linux`

  :white_check_mark: 24 tests built:

- nixosTests.k3s.all.airgap-images-k3s_1_32
- nixosTests.k3s.all.airgap-images-k3s_1_33
- nixosTests.k3s.all.airgap-images-k3s_1_34
- nixosTests.k3s.all.auto-deploy-charts-k3s_1_32
- nixosTests.k3s.all.auto-deploy-charts-k3s_1_33
- nixosTests.k3s.all.auto-deploy-charts-k3s_1_34
- nixosTests.k3s.all.auto-deploy-k3s_1_32
- nixosTests.k3s.all.auto-deploy-k3s_1_33
- nixosTests.k3s.all.auto-deploy-k3s_1_34
- nixosTests.k3s.all.containerd-config-k3s_1_32
- nixosTests.k3s.all.containerd-config-k3s_1_33
- nixosTests.k3s.all.containerd-config-k3s_1_34
- nixosTests.k3s.all.etcd-k3s_1_32
- nixosTests.k3s.all.etcd-k3s_1_33
- nixosTests.k3s.all.etcd-k3s_1_34
- nixosTests.k3s.all.kubelet-config-k3s_1_32
- nixosTests.k3s.all.kubelet-config-k3s_1_33
- nixosTests.k3s.all.kubelet-config-k3s_1_34
- nixosTests.k3s.all.multi-node-k3s_1_32
- nixosTests.k3s.all.multi-node-k3s_1_33
- nixosTests.k3s.all.multi-node-k3s_1_34
- nixosTests.k3s.all.single-node-k3s_1_32
- nixosTests.k3s.all.single-node-k3s_1_33
- nixosTests.k3s.all.single-node-k3s_1_34

  :white_check_mark: 4 packages built:

- k3s
- k3s_1_32
- k3s_1_33
- nixpkgs-manual

Reviewed-by: maevii <maevii@users.noreply.github.com>
