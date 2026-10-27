From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: add peer relay server options
Date: Tue, 27 Oct 2026 03:54:37 +0000
Message-ID: <493899.c6433335572@nixpkgs.nixlore.dev>
In-Reply-To: <493899@nixpkgs.nixlore.dev>
References: <493899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493899#issuecomment-6433335572
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 493899 -p tailscale -p tailscale.passthru.tests`
Commit: [`0b00b599ac26fa19f2350733fd42a74078770e00`](https://github.com/NixOS/nixpkgs/commit/0b00b599ac26fa19f2350733fd42a74078770e00) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0b00b599ac26fa19f2350733fd42a74078770e00..pull/493899/head))
Merge: [`e981526b29613a65b974e4dd12205ea396a1d438`](https://github.com/NixOS/nixpkgs/commit/e981526b29613a65b974e4dd12205ea396a1d438)

Triggered by @Prince213 (25235514)
Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/40443007926/attempts/1

---
### `x86_64-linux`
:x: 1 package failed to build:

- tailscale.passthru.tests.go-drive
:white_check_mark: 20 tests built:

- tailscale.passthru.tests.go-cmd
- tailscale.passthru.tests.go-cmd-testwrapper
- tailscale.passthru.tests.go-control
- tailscale.passthru.tests.go-derp
- tailscale.passthru.tests.go-feature
- tailscale.passthru.tests.go-ipn
- tailscale.passthru.tests.go-k8s-operator
- tailscale.passthru.tests.go-kube
- tailscale.passthru.tests.go-net
- tailscale.passthru.tests.go-other
- tailscale.passthru.tests.go-client
- tailscale.passthru.tests.go-tsnet
- tailscale.passthru.tests.go-tstest
- tailscale.passthru.tests.go-tsweb
- tailscale.passthru.tests.go-types
- tailscale.passthru.tests.go-util
- tailscale.passthru.tests.go-wgengine
- tailscale.passthru.tests.go-ssh
- tailscale.passthru.tests.tailscale-nginx-auth
- tailscale.passthru.tests.headscale
:white_check_mark: 1 package built:

- tailscale

---
### `aarch64-linux`
:x: 1 package failed to build:

- tailscale.passthru.tests.go-drive
:white_check_mark: 19 tests built:

- tailscale.passthru.tests.go-client
- tailscale.passthru.tests.go-cmd-testwrapper
- tailscale.passthru.tests.go-control
- tailscale.passthru.tests.go-derp
- tailscale.passthru.tests.go-feature
- tailscale.passthru.tests.go-ipn
- tailscale.passthru.tests.go-k8s-operator
- tailscale.passthru.tests.go-kube
- tailscale.passthru.tests.go-net
- tailscale.passthru.tests.go-other
- tailscale.passthru.tests.go-cmd
- tailscale.passthru.tests.go-tsnet
- tailscale.passthru.tests.go-tstest
- tailscale.passthru.tests.go-tsweb
- tailscale.passthru.tests.go-types
- tailscale.passthru.tests.go-util
- tailscale.passthru.tests.go-wgengine
- tailscale.passthru.tests.go-ssh
- tailscale.passthru.tests.tailscale-nginx-auth
:white_check_mark: 1 package built:

- tailscale
:grey_question: 1 package not supported on this runner:

- tailscale.passthru.tests.headscale

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 2 packages failed to build:

- tailscale.passthru.tests.go-cmd
- tailscale.passthru.tests.go-ssh
:white_check_mark: 18 tests built:

- tailscale.passthru.tests.go-client
- tailscale.passthru.tests.go-cmd-testwrapper
- tailscale.passthru.tests.go-control
- tailscale.passthru.tests.go-derp
- tailscale.passthru.tests.go-drive
- tailscale.passthru.tests.go-feature
- tailscale.passthru.tests.go-ipn
- tailscale.passthru.tests.go-k8s-operator
- tailscale.passthru.tests.go-kube
- tailscale.passthru.tests.go-net
- tailscale.passthru.tests.go-other
- tailscale.passthru.tests.go-tsnet
- tailscale.passthru.tests.go-tstest
- tailscale.passthru.tests.go-tsweb
- tailscale.passthru.tests.go-types
- tailscale.passthru.tests.go-util
- tailscale.passthru.tests.go-wgengine
- tailscale.passthru.tests.tailscale-nginx-auth
:white_check_mark: 1 package built:

- tailscale
:grey_question: 1 package not supported on this runner:

- tailscale.passthru.tests.headscale
