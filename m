From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mailpit: 1.26.0 -> 1.27.7
Date: Mon, 01 Sep 2025 14:42:46 +0000
Message-ID: <439213.c3242621609@nixpkgs.nixlore.dev>
In-Reply-To: <439213@nixpkgs.nixlore.dev>
References: <439213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439213#issuecomment-3242621609
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 439213`
Commit: `a1fffa47ebad2e7a0c46366fb6097c4b6170d709`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mailpit

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mailpit

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- mailpit

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- mailpit

---

Error logs: `x86_64-darwin`

mailpit
<pre>Building subPackage ./internal/tools
Building subPackage ./sendmail
Building subPackage ./sendmail/cmd
Building subPackage ./server
Building subPackage ./server/apiv1
Building subPackage ./server/handlers
Building subPackage ./server/webhook
Building subPackage ./server/websockets
buildPhase completed in 2 minutes 7 seconds
Running phase: checkPhase
@nix {"action":"setPhase","phase":"checkPhase"}
ok  	github.com/axllent/mailpit/internal/html2text	0.555s
ok  	github.com/axllent/mailpit/internal/htmlcheck	0.679s
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	/private/tmp/nix-build-mailpit-1.27.7.drv-1/source/vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go:700 +0x70b
FAIL	github.com/axllent/mailpit/internal/linkcheck	0.794s
FAIL</pre>

---

Error logs: `aarch64-darwin`

mailpit
<pre>Building subPackage ./internal/tools
Building subPackage ./sendmail
Building subPackage ./sendmail/cmd
Building subPackage ./server
Building subPackage ./server/apiv1
Building subPackage ./server/handlers
Building subPackage ./server/webhook
Building subPackage ./server/websockets
buildPhase completed in 37 seconds
Running phase: checkPhase
@nix {"action":"setPhase","phase":"checkPhase"}
ok  	github.com/axllent/mailpit/internal/html2text	0.645s
ok  	github.com/axllent/mailpit/internal/htmlcheck	0.152s
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	/private/tmp/nix-build-mailpit-1.27.7.drv-0/source/vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go:700 +0x648
FAIL	github.com/axllent/mailpit/internal/linkcheck	0.214s
FAIL</pre>
