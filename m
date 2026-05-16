From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dblab: fix build error, adopt package
Date: Sat, 16 May 2026 04:12:00 +0000
Message-ID: <520716.c4465515846@nixpkgs.nixlore.dev>
In-Reply-To: <520716@nixpkgs.nixlore.dev>
References: <520716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520716#issuecomment-4465515846
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520716`
Commit: [`c007aec0ec12f20e621fa0bc5a7c0310ab48022a`](https://github.com/NixOS/nixpkgs/commit/c007aec0ec12f20e621fa0bc5a7c0310ab48022a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c007aec0ec12f20e621fa0bc5a7c0310ab48022a..pull/520716/head))
Merge: [`3b6d33c3ab3de54f1e92c9efa7be4976048c196c`](https://github.com/NixOS/nixpkgs/commit/3b6d33c3ab3de54f1e92c9efa7be4976048c196c)

Logs: https://github.com/iamanaws/nixpkgs-review-gha/actions/runs/25952270370

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dblab

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dblab

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- dblab

---

Error logs: `x86_64-darwin`

dblab
<pre>go: downloading go.opentelemetry.io/otel v1.37.0
go: downloading github.com/moby/sys/sequential v0.6.0
go: downloading github.com/moby/sys/user v0.4.0
go: downloading github.com/sirupsen/logrus v1.9.3
go: downloading github.com/felixge/httpsnoop v1.0.4
go: downloading go.opentelemetry.io/otel/metric v1.37.0
go: downloading github.com/klauspost/compress v1.18.0
go: downloading github.com/gogo/protobuf v1.3.2
go: downloading github.com/go-logr/logr v1.4.3
go: downloading github.com/tklauser/go-sysconf v0.3.12
go: downloading github.com/ebitengine/purego v0.8.4
go: downloading github.com/go-logr/stdr v1.2.2
go: downloading go.opentelemetry.io/auto/sdk v1.1.0
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	/nix/build/nix-17942-3554898515/go/pkg/mod/modernc.org/libc@v1.63.0/honnef.co/go/netdb/netdb.go:700 +0x705
FAIL	github.com/danvergara/dblab/pkg/client	1.173s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- dblab

---

Error logs: `aarch64-darwin`

dblab
<pre>go: downloading go.opentelemetry.io/otel v1.37.0
go: downloading github.com/moby/sys/sequential v0.6.0
go: downloading github.com/moby/sys/user v0.4.0
go: downloading github.com/sirupsen/logrus v1.9.3
go: downloading github.com/felixge/httpsnoop v1.0.4
go: downloading go.opentelemetry.io/otel/metric v1.37.0
go: downloading github.com/klauspost/compress v1.18.0
go: downloading github.com/gogo/protobuf v1.3.2
go: downloading github.com/go-logr/logr v1.4.3
go: downloading github.com/tklauser/go-sysconf v0.3.12
go: downloading github.com/ebitengine/purego v0.8.4
go: downloading github.com/go-logr/stdr v1.2.2
go: downloading go.opentelemetry.io/auto/sdk v1.1.0
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	/nix/build/nix-31472-2772410552/go/pkg/mod/modernc.org/libc@v1.63.0/honnef.co/go/netdb/netdb.go:700 +0x594
FAIL	github.com/danvergara/dblab/pkg/client	0.021s
FAIL</pre>
