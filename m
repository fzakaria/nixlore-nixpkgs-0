From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graalvm: set GRAALVM_HOME
Date: Wed, 23 Jul 2025 07:09:56 +0000
Message-ID: <426997.c3106144236@nixpkgs.nixlore.dev>
In-Reply-To: <426997@nixpkgs.nixlore.dev>
References: <426997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426997#issuecomment-3106144236
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 426997`
Commit: `ebb1bc42c778f83d8066492ae782ab54661c4a61`

---
### `aarch64-linux`

  :x: 1 package failed to build:

- graalvmPackages.graalvm-ce-musl

  :white_check_mark: 26 packages built:

- babashka
- babashka-unwrapped
- bbin
- certificate-ripper
- clj-kondo
- cljfmt
- cljstyle
- clojure-lsp
- cq
- dapl-native
- dbqn-native
- graalvmPackages.graalvm-ce
- graalvmPackages.graalvm-oracle (graalvmPackages.graalvm-oracle_23)
- graalvmPackages.graalvm-oracle_17
- jet
- keylight-cli
- mvnd
- neil
- scala-update
- tests.writers.bin.babashka
- tests.writers.simple.babashka
- tests.writers.wrapping.babashka
- tests.writers.wrapping.babashka-bin
- vscode-extensions.betterthantomorrow.calva
- yamlscript
- zprint

---
### `x86_64-darwin`

  :white_check_mark: 24 packages built:

- babashka
- babashka-unwrapped
- bbin
- certificate-ripper
- clj-kondo
- cljfmt
- cljstyle
- clojure-lsp
- cq
- graalvmPackages.graalvm-ce
- graalvmPackages.graalvm-oracle (graalvmPackages.graalvm-oracle_23)
- graalvmPackages.graalvm-oracle_17
- jet
- keylight-cli
- mvnd
- neil
- scala-update
- tests.writers.bin.babashka
- tests.writers.simple.babashka
- tests.writers.wrapping.babashka
- tests.writers.wrapping.babashka-bin
- vscode-extensions.betterthantomorrow.calva
- yamlscript
- zprint

---
### `aarch64-darwin`

  :white_check_mark: 24 packages built:

- babashka
- babashka-unwrapped
- bbin
- certificate-ripper
- clj-kondo
- cljfmt
- cljstyle
- clojure-lsp
- cq
- graalvmPackages.graalvm-ce
- graalvmPackages.graalvm-oracle (graalvmPackages.graalvm-oracle_23)
- graalvmPackages.graalvm-oracle_17
- jet
- keylight-cli
- mvnd
- neil
- scala-update
- tests.writers.bin.babashka
- tests.writers.simple.babashka
- tests.writers.wrapping.babashka
- tests.writers.wrapping.babashka-bin
- vscode-extensions.betterthantomorrow.calva
- yamlscript
- zprint

---

Error logs: `aarch64-linux`

graalvmPackages.graalvm-ce-musl
<pre> /build/helloworld (executable)
========================================================================================================================
Finished generating 'helloworld' in 18.2s.
Hello World
Ahead-Of-Time compilation with --static and --libc=musl
Warning: Environment variable 'LOCALE_ARCHIVE' is undefined and therefore not available during image build-time.
========================================================================================================================
GraalVM Native Image: Generating 'helloworld' (static executable)...
========================================================================================================================
For detailed information and explanations on the build output, visit:
https://github.com/oracle/graal/blob/master/docs/reference-manual/native-image/BuildOutput.md
------------------------------------------------------------------------------------------------------------------------

[1/8] Initializing...                                                                                    (0.0s @ 0.07GB)
Error: Default native-compiler executable 'x86_64-linux-musl-gcc' not found via environment variable PATH
Error: To prevent native-toolchain checking provide command-line option -H:-CheckToolchain
------------------------------------------------------------------------------------------------------------------------
                         0.1s (4.0% of total time) in 7 GCs | Peak RSS: 0.40GB | CPU load: 3.88
========================================================================================================================
Failed generating 'helloworld' after 0.9s.</pre>
