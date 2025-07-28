From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubevpn: 2.8.0 -> 2.8.1
Date: Mon, 28 Jul 2025 12:33:04 +0000
Message-ID: <425740.c3127023137@nixpkgs.nixlore.dev>
In-Reply-To: <425740@nixpkgs.nixlore.dev>
References: <425740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425740#issuecomment-3127023137
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 425740`

Logs: https://github.com/katexochen/nixpkgs-review-gha/actions/runs/16568762266

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kubevpn

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kubevpn

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- kubevpn

---

Error logs: `x86_64-darwin`

kubevpn
<pre>Building subPackage ./pkg/syncthing/auto
Building subPackage ./pkg/tun
Building subPackage ./pkg/upgrade
Building subPackage ./pkg/util
Building subPackage ./pkg/util/krew
Building subPackage ./pkg/util/regctl
Building subPackage ./pkg/util/regctl/ascii
Building subPackage ./pkg/webhook
buildPhase completed in 8 minutes 6 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
ok  	github.com/wencaiwulue/kubevpn/v2/cmd/kubevpn/cmds	4.388s
--- FAIL: TestHttpOverUnix (2.01s)
    unix_socket_test.go:45: listen unix /nix/build/nix-build-kubevpn-2.8.1.drv-5481-2482792910/kubevpn.socks1632381029: bind: operation not permitted
    unix_socket_test.go:64: Get "http://test/ws": dial unix /nix/build/nix-build-kubevpn-2.8.1.drv-5481-2482792910/kubevpn.socks1632381029: connect: no such file or directory
--- FAIL: TestConnectionRefuse (0.00s)
    unix_socket_test.go:82: Failed to listen on unix socket /nix/build/nix-build-kubevpn-2.8.1.drv-5481-2482792910/2990703120.sock: listen unix /nix/build/nix-build-kubevpn-2.8.1.drv-5481-2482792910/2990703120.sock: bind: operation not permitted
FAIL
FAIL	github.com/wencaiwulue/kubevpn/v2/pkg/daemon	6.315s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- kubevpn

---

Error logs: `aarch64-darwin`

kubevpn
<pre>Building subPackage ./pkg/syncthing/auto
Building subPackage ./pkg/tun
Building subPackage ./pkg/upgrade
Building subPackage ./pkg/util
Building subPackage ./pkg/util/krew
Building subPackage ./pkg/util/regctl
Building subPackage ./pkg/util/regctl/ascii
Building subPackage ./pkg/webhook
buildPhase completed in 2 minutes 29 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
ok  	github.com/wencaiwulue/kubevpn/v2/cmd/kubevpn/cmds	0.066s
--- FAIL: TestHttpOverUnix (2.00s)
    unix_socket_test.go:45: listen unix /nix/build/nix-build-kubevpn-2.8.1.drv-3700-2473674994/kubevpn.socks936089351: bind: operation not permitted
    unix_socket_test.go:64: Get "http://test/ws": dial unix /nix/build/nix-build-kubevpn-2.8.1.drv-3700-2473674994/kubevpn.socks936089351: connect: no such file or directory
--- FAIL: TestConnectionRefuse (0.00s)
    unix_socket_test.go:82: Failed to listen on unix socket /nix/build/nix-build-kubevpn-2.8.1.drv-3700-2473674994/4162683725.sock: listen unix /nix/build/nix-build-kubevpn-2.8.1.drv-3700-2473674994/4162683725.sock: bind: operation not permitted
FAIL
FAIL	github.com/wencaiwulue/kubevpn/v2/pkg/daemon	2.060s
FAIL</pre>
