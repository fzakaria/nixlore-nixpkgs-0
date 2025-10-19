From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grype: 0.101.0 -> 0.101.1
Date: Sun, 19 Oct 2025 11:31:21 +0000
Message-ID: <453498.c3419592712@nixpkgs.nixlore.dev>
In-Reply-To: <453498@nixpkgs.nixlore.dev>
References: <453498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453498#issuecomment-3419592712
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453498`
Commit: [`7fb2167a0f2c21ac7e0debbce1090f0dbf34f1dd`](https://github.com/NixOS/nixpkgs/commit/7fb2167a0f2c21ac7e0debbce1090f0dbf34f1dd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7fb2167a0f2c21ac7e0debbce1090f0dbf34f1dd..pull/453498/head))
Merge: [`2864780f552ff57a51a3ae8d75d56f7d4e8162e6`](https://github.com/NixOS/nixpkgs/commit/2864780f552ff57a51a3ae8d75d56f7d4e8162e6)

Logs: https://github.com/06kellyjac/nixpkgs-review-gha/actions/runs/18629589374

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- grype
- sbomnix
- sbomnix.dist

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- grype
- sbomnix
- sbomnix.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- grype
- sbomnix
- sbomnix.dist

---

Error logs: `x86_64-darwin`

grype
<pre>go: downloading github.com/cncf/xds/go v0.0.0-20250501225837-2ac532fd4443
go: downloading github.com/go-jose/go-jose/v4 v4.0.5
go: downloading github.com/zeebo/errs v1.4.0
go: downloading github.com/envoyproxy/protoc-gen-validate v1.2.1
go: downloading cel.dev/expr v0.24.0
buildPhase completed in 5 minutes 12 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
patching script interpreter paths in grype/db/v5/distribution/test-fixtures/tls/generate-x509-cert-pair.sh
grype/db/v5/distribution/test-fixtures/tls/generate-x509-cert-pair.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/j3wkpf582ngf1brv85jbgi1fk6c9lspq-bash-5.3p3/bin/bash&quot;
go: downloading github.com/stretchr/testify v1.11.1
go: downloading github.com/davecgh/go-spew v1.1.2-0.20180830191138-d8f796af33cc
go: downloading github.com/pmezard/go-difflib v1.0.1-0.20181226105442-5d4384ee4fb2
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	/nix/build/nix-14817-4008548868/go/pkg/mod/modernc.org/libc@v1.66.10/honnef.co/go/netdb/netdb.go:700 +0x713
FAIL	github.com/anchore/grype/cmd/grype/cli	4.984s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- grype
- sbomnix
- sbomnix.dist

---

Error logs: `aarch64-darwin`

grype
<pre>go: downloading github.com/cncf/xds/go v0.0.0-20250501225837-2ac532fd4443
go: downloading github.com/envoyproxy/protoc-gen-validate v1.2.1
go: downloading cel.dev/expr v0.24.0
go: downloading github.com/go-jose/go-jose/v4 v4.0.5
go: downloading github.com/zeebo/errs v1.4.0
buildPhase completed in 1 minutes 33 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
patching script interpreter paths in grype/db/v5/distribution/test-fixtures/tls/generate-x509-cert-pair.sh
grype/db/v5/distribution/test-fixtures/tls/generate-x509-cert-pair.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/xhsnsmvh1ka5mxszd1psxq36vaanb8jy-bash-5.3p3/bin/bash&quot;
go: downloading github.com/stretchr/testify v1.11.1
go: downloading github.com/davecgh/go-spew v1.1.2-0.20180830191138-d8f796af33cc
go: downloading github.com/pmezard/go-difflib v1.0.1-0.20181226105442-5d4384ee4fb2
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	/nix/build/nix-11926-760767022/go/pkg/mod/modernc.org/libc@v1.66.10/honnef.co/go/netdb/netdb.go:700 +0x5b8
FAIL	github.com/anchore/grype/cmd/grype/cli	0.053s
FAIL</pre>
