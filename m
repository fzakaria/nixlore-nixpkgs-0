From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_25: 1.25.0 -> 1.25.1
Date: Mon, 08 Sep 2025 01:06:59 +0000
Message-ID: <441005.c3264252313@nixpkgs.nixlore.dev>
In-Reply-To: <441005@nixpkgs.nixlore.dev>
References: <441005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441005#issuecomment-3264252313
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 441005`
Commit: [`f68798a02e30b181515eceef1dc867fad7a12ced`](https://github.com/NixOS/nixpkgs/commit/f68798a02e30b181515eceef1dc867fad7a12ced) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f68798a02e30b181515eceef1dc867fad7a12ced..pull/441005/head))
Merge: [`6ba9b1787d6a880b1148bf5d527a515d3974b8db`](https://github.com/NixOS/nixpkgs/commit/6ba9b1787d6a880b1148bf5d527a515d3974b8db)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/17533190530

---
### `x86_64-linux`

  :white_check_mark: 29 packages built:

- bluetuith
- caddy
- delve
- dnscontrol
- evcc
- go-camo
- go_1_25 (go_latest)
- golangci-lint
- golangci-lint-langserver
- gopls
- goreleaser
- gotenberg
- gotenberg.hyphen
- govulncheck
- helmfile
- helmfile-wrapped
- pocket-id
- readeck
- sshwifty
- styx
- styx.lib
- styx.themes
- terraform-providers.talos
- terragrunt
- typescript-go
- upcloud-cli
- wakapi
- wox
- ycmd

---
### `aarch64-linux`

  :white_check_mark: 29 packages built:

- bluetuith
- caddy
- delve
- dnscontrol
- evcc
- go-camo
- go_1_25 (go_latest)
- golangci-lint
- golangci-lint-langserver
- gopls
- goreleaser
- gotenberg
- gotenberg.hyphen
- govulncheck
- helmfile
- helmfile-wrapped
- pocket-id
- readeck
- sshwifty
- styx
- styx.lib
- styx.themes
- terraform-providers.talos
- terragrunt
- typescript-go
- upcloud-cli
- wakapi
- wox
- ycmd

---
### `x86_64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- go-camo
- pocket-id
- wakapi

  :white_check_mark: 21 packages built:

- caddy
- delve
- dnscontrol
- evcc
- go_1_25 (go_latest)
- golangci-lint
- golangci-lint-langserver
- gopls
- goreleaser
- govulncheck
- helmfile
- helmfile-wrapped
- readeck
- styx
- styx.lib
- styx.themes
- terraform-providers.talos
- terragrunt
- typescript-go
- upcloud-cli
- ycmd

---

Error logs: `x86_64-darwin`

go-camo
<pre>testing.tRunner.func1.2({0x1049a9260, 0xc0000441d0})
	/nix/store/ygzywlf0xadh6za6xdwn1n9mrws7pwvk-go-1.25.1/share/go/src/testing/testing.go:1872 +0x237
testing.tRunner.func1()
	/nix/store/ygzywlf0xadh6za6xdwn1n9mrws7pwvk-go-1.25.1/share/go/src/testing/testing.go:1875 +0x35b
panic({0x1049a9260?, 0xc0000441d0?})
	/nix/store/ygzywlf0xadh6za6xdwn1n9mrws7pwvk-go-1.25.1/share/go/src/runtime/panic.go:783 +0x132
net/http/httptest.newLocalListener()
	/nix/store/ygzywlf0xadh6za6xdwn1n9mrws7pwvk-go-1.25.1/share/go/src/net/http/httptest/server.go:71 +0xda
net/http/httptest.NewUnstartedServer(...)
	/nix/store/ygzywlf0xadh6za6xdwn1n9mrws7pwvk-go-1.25.1/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x104a8e260, 0xc00007e660})
	/nix/store/ygzywlf0xadh6za6xdwn1n9mrws7pwvk-go-1.25.1/share/go/src/net/http/httptest/server.go:106 +0x25
github.com/cactus/go-camo/v2/pkg/camo.TestTimeout(0xc000184540)
	/nix/build/nix-build-go-camo-2.6.5.drv-7451-2769720135/source/pkg/camo/proxy_timeout_test.go:37 +0x16a
testing.tRunner(0xc000184540, 0x104a87840)
	/nix/store/ygzywlf0xadh6za6xdwn1n9mrws7pwvk-go-1.25.1/share/go/src/testing/testing.go:1934 +0xea
created by testing.(*T).Run in goroutine 1
	/nix/store/ygzywlf0xadh6za6xdwn1n9mrws7pwvk-go-1.25.1/share/go/src/testing/testing.go:1997 +0x465
FAIL	github.com/cactus/go-camo/v2/pkg/camo	1.127s
FAIL</pre>

pocket-id
<pre>Building subPackage ./internal/utils/cookie
Building subPackage ./internal/utils/crypto
Building subPackage ./internal/utils/email
Building subPackage ./internal/utils/image
Building subPackage ./internal/utils/jwk
Building subPackage ./internal/utils/signals
Building subPackage ./internal/utils/sqlite
Building subPackage ./internal/utils/systemd
Building subPackage ./internal/utils/testing
Building subPackage ./resources
buildPhase completed in 11 minutes 48 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	/nix/build/nix-build-pocket-id-1.10.0.drv-7451-2769720143/source/backend/vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go:700 +0x713
FAIL	github.com/pocket-id/pocket-id/backend/internal/bootstrap	1.998s
FAIL</pre>

wakapi
<pre>Building subPackage ./routes/relay
Building subPackage ./routes/utils
Building subPackage ./services
Building subPackage ./services/imports
Building subPackage ./services/mail
Building subPackage ./static/docs
Building subPackage ./utils
Building subPackage ./utils/fs
Building subPackage ./views
Building subPackage ./views/mail
buildPhase completed in 4 minutes 22 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	/nix/build/nix-build-wakapi-2.15.0.drv-7451-2769720150/source/vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go:700 +0x713
FAIL	github.com/muety/wakapi/config	1.087s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- go-camo
- pocket-id
- wakapi

  :white_check_mark: 21 packages built:

- caddy
- delve
- dnscontrol
- evcc
- go_1_25 (go_latest)
- golangci-lint
- golangci-lint-langserver
- gopls
- goreleaser
- govulncheck
- helmfile
- helmfile-wrapped
- readeck
- styx
- styx.lib
- styx.themes
- terraform-providers.talos
- terragrunt
- typescript-go
- upcloud-cli
- ycmd

---

Error logs: `aarch64-darwin`

go-camo
<pre>testing.tRunner.func1.2({0x100f9f140, 0x14000042540})
	/nix/store/hdbabk78d03sxbgbalhnqzi0v94yzq8c-go-1.25.1/share/go/src/testing/testing.go:1872 +0x190
testing.tRunner.func1()
	/nix/store/hdbabk78d03sxbgbalhnqzi0v94yzq8c-go-1.25.1/share/go/src/testing/testing.go:1875 +0x31c
panic({0x100f9f140?, 0x14000042540?})
	/nix/store/hdbabk78d03sxbgbalhnqzi0v94yzq8c-go-1.25.1/share/go/src/runtime/panic.go:783 +0x120
net/http/httptest.newLocalListener()
	/nix/store/hdbabk78d03sxbgbalhnqzi0v94yzq8c-go-1.25.1/share/go/src/net/http/httptest/server.go:71 +0xd4
net/http/httptest.NewUnstartedServer(...)
	/nix/store/hdbabk78d03sxbgbalhnqzi0v94yzq8c-go-1.25.1/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x101083ee0, 0x14000042500})
	/nix/store/hdbabk78d03sxbgbalhnqzi0v94yzq8c-go-1.25.1/share/go/src/net/http/httptest/server.go:106 +0x28
github.com/cactus/go-camo/v2/pkg/camo.TestServerChunkTooBig(0x14000223180)
	/nix/build/nix-build-go-camo-2.6.5.drv-18387-3763314644/source/pkg/camo/proxy_timeout_test.go:259 +0xe4
testing.tRunner(0x14000223180, 0x10107d4b0)
	/nix/store/hdbabk78d03sxbgbalhnqzi0v94yzq8c-go-1.25.1/share/go/src/testing/testing.go:1934 +0xc8
created by testing.(*T).Run in goroutine 1
	/nix/store/hdbabk78d03sxbgbalhnqzi0v94yzq8c-go-1.25.1/share/go/src/testing/testing.go:1997 +0x364
FAIL	github.com/cactus/go-camo/v2/pkg/camo	0.030s
FAIL</pre>

pocket-id
<pre>Building subPackage ./internal/utils/cookie
Building subPackage ./internal/utils/crypto
Building subPackage ./internal/utils/email
Building subPackage ./internal/utils/image
Building subPackage ./internal/utils/jwk
Building subPackage ./internal/utils/signals
Building subPackage ./internal/utils/sqlite
Building subPackage ./internal/utils/systemd
Building subPackage ./internal/utils/testing
Building subPackage ./resources
buildPhase completed in 3 minutes 23 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	/nix/build/nix-build-pocket-id-1.10.0.drv-18387-3763314652/source/backend/vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go:700 +0x5b8
FAIL	github.com/pocket-id/pocket-id/backend/internal/bootstrap	0.044s
FAIL</pre>

wakapi
<pre>Building subPackage ./routes/relay
Building subPackage ./routes/utils
Building subPackage ./services
Building subPackage ./services/imports
Building subPackage ./services/mail
Building subPackage ./static/docs
Building subPackage ./utils
Building subPackage ./utils/fs
Building subPackage ./views
Building subPackage ./views/mail
buildPhase completed in 1 minutes 27 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	/nix/build/nix-build-wakapi-2.15.0.drv-18387-3763314659/source/vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go:700 +0x5b8
FAIL	github.com/muety/wakapi/config	0.027s
FAIL</pre>
