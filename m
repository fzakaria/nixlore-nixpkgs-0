From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coredns: 1.13.2 -> 1.14.1
Date: Sun, 18 Jan 2026 18:46:11 +0000
Message-ID: <480354.c3765597656@nixpkgs.nixlore.dev>
In-Reply-To: <480354@nixpkgs.nixlore.dev>
References: <480354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480354#issuecomment-3765597656
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 480354 --additional-package nixosTests.kubernetes`
Commit: `f885e0fe55be96b1770b22259fbf81b42e4457ba`

---
### `x86_64-linux`

  :white_check_mark: 4 tests built:

- nixosTests.kubernetes.dns-multi-node
- nixosTests.kubernetes.dns-single-node
- nixosTests.kubernetes.rbac-multi-node
- nixosTests.kubernetes.rbac-single-node

  :white_check_mark: 5 packages built:

- coredns
- coredns.man
- kuma
- kuma-experimental
- nixpkgs-manual

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- coredns
- coredns.man
- kuma
- kuma-experimental
- nixpkgs-manual

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- coredns
- coredns.man
- kuma
- kuma-experimental

  :white_check_mark: 1 package built:

- nixpkgs-manual

---

Error logs: `aarch64-darwin`

coredns
<pre>Running phase: unpackPhase
unpacking source archive /nix/store/087m2hywh8i9sa25ij4yhwbzarlkasql-source
source root is source
Running phase: patchPhase
substituteStream() in derivation coredns-1.14.1: ERROR: pattern TestCorefile1 doesn&#x27;t match anything in file &#x27;test/corefile_test.go&#x27;</pre>
