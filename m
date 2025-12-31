From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.nix_2_28: unbreak builds
Date: Wed, 31 Dec 2025 20:07:32 +0000
Message-ID: <475643.c3702836168@nixpkgs.nixlore.dev>
In-Reply-To: <475643@nixpkgs.nixlore.dev>
References: <475643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475643#issuecomment-3702836168
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 475643`
Commit: `fe9d8db6da2772b4dda44a8bff668b6486a52365`

---
### `x86_64-darwin`

  :x: 27 packages failed to build:

- attic-client
- cachix (cachix.bin)
- devenv
- haskellPackages.cachix
- haskellPackages.cachix.bin
- haskellPackages.cachix.doc
- haskellPackages.hercules-ci-agent
- haskellPackages.hercules-ci-agent.doc
- haskellPackages.hercules-ci-cli
- haskellPackages.hercules-ci-cli.doc
- haskellPackages.hercules-ci-cnix-expr
- haskellPackages.hercules-ci-cnix-expr.doc
- haskellPackages.hercules-ci-cnix-store
- haskellPackages.hercules-ci-cnix-store.doc
- haskellPackages.nix-serve-ng
- haskellPackages.nix-serve-ng.doc
- hci
- hercules-ci-agent
- nix-du
- nix-serve-ng
- nixVersions.nix_2_28
- nixVersions.nix_2_28.dev
- nixVersions.nix_2_28.doc
- nixVersions.nix_2_28.man
- omnix
- tests.haskell.cabalSdist.hercules-ci-cnix-store
- tests.haskell.cabalSdist.hercules-ci-cnix-store.doc

---

Error logs: `x86_64-darwin`

nixVersions.nix_2_28
<pre>tests/functional/nix-shell.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/a5kqrf4vqb287bfs1y2k9pivy0qj729g-bash-5.3p3/bin/bash&quot;
tests/functional/fixed.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/a5kqrf4vqb287bfs1y2k9pivy0qj729g-bash-5.3p3/bin/bash&quot;
tests/functional/gc-runtime.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/a5kqrf4vqb287bfs1y2k9pivy0qj729g-bash-5.3p3/bin/bash&quot;
tests/functional/export.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/a5kqrf4vqb287bfs1y2k9pivy0qj729g-bash-5.3p3/bin/bash&quot;
tests/functional/push-to-store-old.sh: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/a5kqrf4vqb287bfs1y2k9pivy0qj729g-bash-5.3p3/bin/sh&quot;
tests/functional/pass-as-file.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/a5kqrf4vqb287bfs1y2k9pivy0qj729g-bash-5.3p3/bin/bash&quot;
tests/functional/nested-sandboxing.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/a5kqrf4vqb287bfs1y2k9pivy0qj729g-bash-5.3p3/bin/bash&quot;
tests/functional/nix-copy-ssh-ng.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/a5kqrf4vqb287bfs1y2k9pivy0qj729g-bash-5.3p3/bin/bash&quot;
tests/functional/git-hashing/simple.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/a5kqrf4vqb287bfs1y2k9pivy0qj729g-bash-5.3p3/bin/bash&quot;
tests/functional/git-hashing/fixed.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/a5kqrf4vqb287bfs1y2k9pivy0qj729g-bash-5.3p3/bin/bash&quot;
tests/functional/chroot-store.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/a5kqrf4vqb287bfs1y2k9pivy0qj729g-bash-5.3p3/bin/bash&quot;
tests/functional/fetchurl.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/a5kqrf4vqb287bfs1y2k9pivy0qj729g-bash-5.3p3/bin/bash&quot;
tests/functional/experimental-features.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/a5kqrf4vqb287bfs1y2k9pivy0qj729g-bash-5.3p3/bin/bash&quot;
tests/functional/impure-env.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/a5kqrf4vqb287bfs1y2k9pivy0qj729g-bash-5.3p3/bin/bash&quot;
tests/functional/compute-levels.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/a5kqrf4vqb287bfs1y2k9pivy0qj729g-bash-5.3p3/bin/bash&quot;
tests/functional/timeout.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/a5kqrf4vqb287bfs1y2k9pivy0qj729g-bash-5.3p3/bin/bash&quot;
tests/functional/path-from-hash-part.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/a5kqrf4vqb287bfs1y2k9pivy0qj729g-bash-5.3p3/bin/bash&quot;
tests/functional/test-libstoreconsumer.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/a5kqrf4vqb287bfs1y2k9pivy0qj729g-bash-5.3p3/bin/bash&quot;
tests/functional/substitute-with-invalid-ca.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/a5kqrf4vqb287bfs1y2k9pivy0qj729g-bash-5.3p3/bin/bash&quot;
chmod: changing permissions of &#x27;/&#x27;: Read-only file system</pre>
