From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ipfs-cluster: fix build
Date: Tue, 07 Oct 2025 20:09:32 +0000
Message-ID: <449514.c3378543241@nixpkgs.nixlore.dev>
In-Reply-To: <449514@nixpkgs.nixlore.dev>
References: <449514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449514#issuecomment-3378543241
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 449514`
Commit: [`cec953dad51726827d0343a940c70286b9d3ca2e`](https://github.com/NixOS/nixpkgs/commit/cec953dad51726827d0343a940c70286b9d3ca2e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cec953dad51726827d0343a940c70286b9d3ca2e..pull/449514/head))
Merge: [`6d6a87bbbbaeff1fc42d015308c9a37048612595`](https://github.com/NixOS/nixpkgs/commit/6d6a87bbbbaeff1fc42d015308c9a37048612595)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18323142797

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ipfs-cluster

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ipfs-cluster

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- ipfs-cluster

---

Error logs: `x86_64-darwin`

ipfs-cluster
<pre>    ipfscluster_test.go:340: failed to listen on any addresses: [listen tcp4 127.0.0.1:0: bind: operation not permitted]
    ipfscluster_test.go:340: failed to listen on any addresses: [listen tcp4 127.0.0.1:0: bind: operation not permitted]
    ipfscluster_test.go:340: failed to listen on any addresses: [listen tcp4 127.0.0.1:0: bind: operation not permitted]
--- FAIL: TestClustersPeerRejoin (1.00s)
    ipfscluster_test.go:340: failed to listen on any addresses: [listen tcp4 127.0.0.1:0: bind: operation not permitted]
    ipfscluster_test.go:340: failed to listen on any addresses: [listen tcp4 127.0.0.1:0: bind: operation not permitted]
    ipfscluster_test.go:340: failed to listen on any addresses: [listen tcp4 127.0.0.1:0: bind: operation not permitted]
    ipfscluster_test.go:340: failed to listen on any addresses: [listen tcp4 127.0.0.1:0: bind: operation not permitted]
    ipfscluster_test.go:340: failed to listen on any addresses: [listen tcp4 127.0.0.1:0: bind: operation not permitted]
    ipfscluster_test.go:340: failed to listen on any addresses: [listen tcp4 127.0.0.1:0: bind: operation not permitted]
--- FAIL: TestSimplePNet (0.61s)
    ipfscluster_test.go:340: failed to listen on any addresses: [listen tcp4 127.0.0.1:0: bind: operation not permitted]
    ipfscluster_test.go:340: failed to listen on any addresses: [listen tcp4 127.0.0.1:0: bind: operation not permitted]
    ipfscluster_test.go:340: failed to listen on any addresses: [listen tcp4 127.0.0.1:0: bind: operation not permitted]
    ipfscluster_test.go:340: failed to listen on any addresses: [listen tcp4 127.0.0.1:0: bind: operation not permitted]
    ipfscluster_test.go:340: failed to listen on any addresses: [listen tcp4 127.0.0.1:0: bind: operation not permitted]
    ipfscluster_test.go:340: failed to listen on any addresses: [listen tcp4 127.0.0.1:0: bind: operation not permitted]
FAIL
FAIL	github.com/ipfs-cluster/ipfs-cluster	15.418s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- ipfs-cluster

---

Error logs: `aarch64-darwin`

ipfs-cluster
<pre>    ipfscluster_test.go:340: failed to listen on any addresses: [listen tcp4 127.0.0.1:0: bind: operation not permitted]
    ipfscluster_test.go:340: failed to listen on any addresses: [listen tcp4 127.0.0.1:0: bind: operation not permitted]
    ipfscluster_test.go:340: failed to listen on any addresses: [listen tcp4 127.0.0.1:0: bind: operation not permitted]
--- FAIL: TestClustersPeerRejoin (0.46s)
    ipfscluster_test.go:340: failed to listen on any addresses: [listen tcp4 127.0.0.1:0: bind: operation not permitted]
    ipfscluster_test.go:340: failed to listen on any addresses: [listen tcp4 127.0.0.1:0: bind: operation not permitted]
    ipfscluster_test.go:340: failed to listen on any addresses: [listen tcp4 127.0.0.1:0: bind: operation not permitted]
    ipfscluster_test.go:340: failed to listen on any addresses: [listen tcp4 127.0.0.1:0: bind: operation not permitted]
    ipfscluster_test.go:340: failed to listen on any addresses: [listen tcp4 127.0.0.1:0: bind: operation not permitted]
    ipfscluster_test.go:340: failed to listen on any addresses: [listen tcp4 127.0.0.1:0: bind: operation not permitted]
--- FAIL: TestSimplePNet (0.53s)
    ipfscluster_test.go:340: failed to listen on any addresses: [listen tcp4 127.0.0.1:0: bind: operation not permitted]
    ipfscluster_test.go:340: failed to listen on any addresses: [listen tcp4 127.0.0.1:0: bind: operation not permitted]
    ipfscluster_test.go:340: failed to listen on any addresses: [listen tcp4 127.0.0.1:0: bind: operation not permitted]
    ipfscluster_test.go:340: failed to listen on any addresses: [listen tcp4 127.0.0.1:0: bind: operation not permitted]
    ipfscluster_test.go:340: failed to listen on any addresses: [listen tcp4 127.0.0.1:0: bind: operation not permitted]
    ipfscluster_test.go:340: failed to listen on any addresses: [listen tcp4 127.0.0.1:0: bind: operation not permitted]
FAIL
FAIL	github.com/ipfs-cluster/ipfs-cluster	10.961s
FAIL</pre>
