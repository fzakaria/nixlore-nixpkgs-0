From: "DaVinci42" <DaVinci42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grype: 0.105.0 -> 0.108.0
Date: Wed, 11 Feb 2026 12:10:49 +0000
Message-ID: <489377.c3884032232@nixpkgs.nixlore.dev>
In-Reply-To: <489377@nixpkgs.nixlore.dev>
References: <489377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489377#issuecomment-3884032232
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 489377`
Commit: [`a9a3d221b1bc36f31a79bc2ae6fbfc835287e8a9`](https://github.com/NixOS/nixpkgs/commit/a9a3d221b1bc36f31a79bc2ae6fbfc835287e8a9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a9a3d221b1bc36f31a79bc2ae6fbfc835287e8a9..pull/489377/head))
Merge: [`486c1ce4f5ecf73faa67e1b4ea4f58b34ec311db`](https://github.com/NixOS/nixpkgs/commit/486c1ce4f5ecf73faa67e1b4ea4f58b34ec311db)

Logs: https://github.com/DaVinci42/nixpkgs-review-gha/actions/runs/21904163289

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- grummage
- grummage.dist
- grype
- sbomnix
- sbomnix.dist

---

Error logs: `x86_64-linux`

grype
<pre>go: downloading github.com/cloudflare/circl v1.6.1
go: downloading gopkg.in/warnings.v0 v0.1.2
go: downloading github.com/modern-go/concurrent v0.0.0-20180306012644-bacd9c7ef1dd
go: downloading github.com/modern-go/reflect2 v1.0.3-0.20250322232337-35a7c28c31ee
go: downloading github.com/golang/groupcache v0.0.0-20241129210726-2c02b8208cf8
go: downloading github.com/kevinburke/ssh_config v1.2.0
go: downloading github.com/skeema/knownhosts v1.3.1
go: downloading github.com/xanzy/ssh-agent v0.3.3
go: downloading github.com/spiffe/go-spiffe/v2 v2.5.0
go: downloading github.com/cncf/xds/go v0.0.0-20250501225837-2ac532fd4443
go: downloading github.com/go-jose/go-jose/v4 v4.1.2
go: downloading github.com/zeebo/errs v1.4.0
go: downloading github.com/envoyproxy/protoc-gen-validate v1.2.1
go: downloading cel.dev/expr v0.24.0
buildPhase completed in 2 minutes 51 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
patching script interpreter paths in grype/db/v5/distribution/test-fixtures/tls/generate-x509-cert-pair.sh
grype/db/v5/distribution/test-fixtures/tls/generate-x509-cert-pair.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/bash&quot;
substituteStream() in derivation grype-0.108.0: ERROR: pattern Test_dpkgUseCPEsForEOLEnvVar doesn&#x27;t match anything in file &#x27;test/cli/utils_test.go&#x27;</pre>

---
### `aarch64-linux`

  :x: 5 packages failed to build:

- grummage
- grummage.dist
- grype
- sbomnix
- sbomnix.dist

---

Error logs: `aarch64-linux`

grype
<pre>go: downloading github.com/cloudflare/circl v1.6.1
go: downloading gopkg.in/warnings.v0 v0.1.2
go: downloading github.com/modern-go/concurrent v0.0.0-20180306012644-bacd9c7ef1dd
go: downloading github.com/modern-go/reflect2 v1.0.3-0.20250322232337-35a7c28c31ee
go: downloading github.com/golang/groupcache v0.0.0-20241129210726-2c02b8208cf8
go: downloading github.com/kevinburke/ssh_config v1.2.0
go: downloading github.com/skeema/knownhosts v1.3.1
go: downloading github.com/xanzy/ssh-agent v0.3.3
go: downloading github.com/spiffe/go-spiffe/v2 v2.5.0
go: downloading github.com/cncf/xds/go v0.0.0-20250501225837-2ac532fd4443
go: downloading github.com/go-jose/go-jose/v4 v4.1.2
go: downloading github.com/zeebo/errs v1.4.0
go: downloading github.com/envoyproxy/protoc-gen-validate v1.2.1
go: downloading cel.dev/expr v0.24.0
buildPhase completed in 1 minutes 58 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
patching script interpreter paths in grype/db/v5/distribution/test-fixtures/tls/generate-x509-cert-pair.sh
grype/db/v5/distribution/test-fixtures/tls/generate-x509-cert-pair.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/mxq13s0brxw1qdmh2qghdgd2gbk3hpwj-bash-5.3p9/bin/bash&quot;
substituteStream() in derivation grype-0.108.0: ERROR: pattern Test_dpkgUseCPEsForEOLEnvVar doesn&#x27;t match anything in file &#x27;test/cli/utils_test.go&#x27;</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 5 packages failed to build:

- grummage
- grummage.dist
- grype
- sbomnix
- sbomnix.dist

---

Error logs: `x86_64-darwin`

grype
<pre>go: downloading github.com/cloudflare/circl v1.6.1
go: downloading gopkg.in/warnings.v0 v0.1.2
go: downloading github.com/modern-go/concurrent v0.0.0-20180306012644-bacd9c7ef1dd
go: downloading github.com/modern-go/reflect2 v1.0.3-0.20250322232337-35a7c28c31ee
go: downloading github.com/golang/groupcache v0.0.0-20241129210726-2c02b8208cf8
go: downloading github.com/kevinburke/ssh_config v1.2.0
go: downloading github.com/skeema/knownhosts v1.3.1
go: downloading github.com/xanzy/ssh-agent v0.3.3
go: downloading github.com/spiffe/go-spiffe/v2 v2.5.0
go: downloading github.com/cncf/xds/go v0.0.0-20250501225837-2ac532fd4443
go: downloading github.com/envoyproxy/protoc-gen-validate v1.2.1
go: downloading github.com/go-jose/go-jose/v4 v4.1.2
go: downloading github.com/zeebo/errs v1.4.0
go: downloading cel.dev/expr v0.24.0
buildPhase completed in 5 minutes 36 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
patching script interpreter paths in grype/db/v5/distribution/test-fixtures/tls/generate-x509-cert-pair.sh
grype/db/v5/distribution/test-fixtures/tls/generate-x509-cert-pair.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/6sqvkdyg4hx74sm0z6xna3r7swqclrk8-bash-5.3p9/bin/bash&quot;
substituteStream() in derivation grype-0.108.0: ERROR: pattern Test_dpkgUseCPEsForEOLEnvVar doesn&#x27;t match anything in file &#x27;test/cli/utils_test.go&#x27;</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 5 packages failed to build:

- grummage
- grummage.dist
- grype
- sbomnix
- sbomnix.dist

---

Error logs: `aarch64-darwin`

grype
<pre>go: downloading github.com/cloudflare/circl v1.6.1
go: downloading github.com/modern-go/concurrent v0.0.0-20180306012644-bacd9c7ef1dd
go: downloading github.com/modern-go/reflect2 v1.0.3-0.20250322232337-35a7c28c31ee
go: downloading gopkg.in/warnings.v0 v0.1.2
go: downloading github.com/golang/groupcache v0.0.0-20241129210726-2c02b8208cf8
go: downloading github.com/kevinburke/ssh_config v1.2.0
go: downloading github.com/skeema/knownhosts v1.3.1
go: downloading github.com/xanzy/ssh-agent v0.3.3
go: downloading github.com/spiffe/go-spiffe/v2 v2.5.0
go: downloading github.com/cncf/xds/go v0.0.0-20250501225837-2ac532fd4443
go: downloading github.com/envoyproxy/protoc-gen-validate v1.2.1
go: downloading cel.dev/expr v0.24.0
go: downloading github.com/go-jose/go-jose/v4 v4.1.2
go: downloading github.com/zeebo/errs v1.4.0
buildPhase completed in 2 minutes 36 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
patching script interpreter paths in grype/db/v5/distribution/test-fixtures/tls/generate-x509-cert-pair.sh
grype/db/v5/distribution/test-fixtures/tls/generate-x509-cert-pair.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/vlfjhc9730i65q1xhzf51kzh58s9kxnp-bash-5.3p9/bin/bash&quot;
substituteStream() in derivation grype-0.108.0: ERROR: pattern Test_dpkgUseCPEsForEOLEnvVar doesn&#x27;t match anything in file &#x27;test/cli/utils_test.go&#x27;</pre>
