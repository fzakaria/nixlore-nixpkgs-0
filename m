From: "lonerOrz" <lonerOrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm: fix native-image segfault from patchelf rpath rewrite
Date: Sun, 25 Oct 2026 14:15:48 +0000
Message-ID: <578694.c6398744030@nixpkgs.nixlore.dev>
In-Reply-To: <578694@nixpkgs.nixlore.dev>
References: <578694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578694#issuecomment-6398744030
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`6a91201`](https://github.com/Defelo/nixpkgs-review-gha/commit/6a9120172f87fa919d544ecb8eec92d7ba667bf1))

Command: `nixpkgs-review pr 578694`
Commit: [`3f42ed0fae5ade102fc3e518aa01f660e8ddd3c3`](https://github.com/NixOS/nixpkgs/commit/3f42ed0fae5ade102fc3e518aa01f660e8ddd3c3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3f42ed0fae5ade102fc3e518aa01f660e8ddd3c3..pull/578694/head))
Merge: [`8c1b9b7f296cce514706ea938235ee869095530f`](https://github.com/NixOS/nixpkgs/commit/8c1b9b7f296cce514706ea938235ee869095530f)

Logs: https://github.com/lonerOrz/nixpkgs-review-gha/actions/runs/40179686356/attempts/1

---
### `x86_64-linux`

  :fast_forward: 4 packages blacklisted:

- tests.writers.bin.babashka
- tests.writers.simple.babashka
- tests.writers.wrapping.babashka
- tests.writers.wrapping.babashka-bin

  :x: 1 package failed to build:

- dbqn-native

  :white_check_mark: 24 packages built:

- babashka-unwrapped
- bbin
- clj-kondo
- cljfmt
- cljstyle
- clojure-lsp
- babashka
- cq
- dapl-native
- graalvmPackages.graalvm-ce
- graalvmPackages.graalvm-ce-musl
- graalvmPackages.graalvm-oracle (graalvmPackages.graalvm-oracle_25)
- graalvmPackages.graalvm-oracle_17
- jet
- certificate-ripper
- keylight-cli
- mvnd
- neil
- scala-update
- vscode-extensions.betterthantomorrow.calva
- yamlscript
- zprint
- clojure-mcp-light
- jfmt-java

---
### `aarch64-linux`

  :fast_forward: 4 packages blacklisted:

- tests.writers.bin.babashka
- tests.writers.simple.babashka
- tests.writers.wrapping.babashka
- tests.writers.wrapping.babashka-bin

  :x: 1 package failed to build:

- jfmt-java

  :white_check_mark: 24 packages built:

- babashka-unwrapped
- bbin
- clj-kondo
- cljfmt
- cljstyle
- clojure-lsp
- babashka
- cq
- dapl-native
- dbqn-native
- graalvmPackages.graalvm-ce
- graalvmPackages.graalvm-ce-musl
- graalvmPackages.graalvm-oracle (graalvmPackages.graalvm-oracle_25)
- graalvmPackages.graalvm-oracle_17
- jet
- certificate-ripper
- keylight-cli
- mvnd
- neil
- scala-update
- vscode-extensions.betterthantomorrow.calva
- yamlscript
- zprint
- clojure-mcp-light

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 4 packages blacklisted:

- tests.writers.bin.babashka
- tests.writers.simple.babashka
- tests.writers.wrapping.babashka
- tests.writers.wrapping.babashka-bin

  :x: 8 packages failed to build:

- babashka
- babashka-unwrapped
- bbin
- clojure-lsp
- clojure-mcp-light
- keylight-cli
- neil
- vscode-extensions.betterthantomorrow.calva

  :white_check_mark: 13 packages built:

- certificate-ripper
- clj-kondo
- cljfmt
- cljstyle
- cq
- graalvmPackages.graalvm-ce
- graalvmPackages.graalvm-oracle (graalvmPackages.graalvm-oracle_25)
- graalvmPackages.graalvm-oracle_17
- jet
- mvnd
- scala-update
- yamlscript
- zprint
