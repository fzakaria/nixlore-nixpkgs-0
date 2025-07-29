From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubevpn: 2.8.0 -> 2.8.1
Date: Tue, 29 Jul 2025 07:14:59 +0000
Message-ID: <425740.c3131021248@nixpkgs.nixlore.dev>
In-Reply-To: <425740@nixpkgs.nixlore.dev>
References: <425740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425740#issuecomment-3131021248
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 425740`

Logs: https://github.com/katexochen/nixpkgs-review-gha/actions/runs/16588901257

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
<pre>Building subPackage ./pkg/log
Building subPackage ./pkg/ssh
Building subPackage ./pkg/syncthing
Building subPackage ./pkg/syncthing/auto
Building subPackage ./pkg/tun
Building subPackage ./pkg/upgrade
Building subPackage ./pkg/util
Building subPackage ./pkg/util/krew
Building subPackage ./pkg/util/regctl
Building subPackage ./pkg/util/regctl/ascii
Building subPackage ./pkg/webhook
buildPhase completed in 9 minutes 1 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
ok  	github.com/wencaiwulue/kubevpn/v2/cmd/kubevpn/cmds	5.168s
--- FAIL: TestConnectionRefuse (0.00s)
    unix_socket_test.go:82: Failed to listen on unix socket /nix/build/nix-build-kubevpn-2.8.1.drv-5726-2714288481/3498967615.sock: listen unix /nix/build/nix-build-kubevpn-2.8.1.drv-5726-2714288481/3498967615.sock: bind: operation not permitted
FAIL
FAIL	github.com/wencaiwulue/kubevpn/v2/pkg/daemon	3.986s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- kubevpn

---

Error logs: `aarch64-darwin`

kubevpn
<pre>Building subPackage ./pkg/log
Building subPackage ./pkg/ssh
Building subPackage ./pkg/syncthing
Building subPackage ./pkg/syncthing/auto
Building subPackage ./pkg/tun
Building subPackage ./pkg/upgrade
Building subPackage ./pkg/util
Building subPackage ./pkg/util/krew
Building subPackage ./pkg/util/regctl
Building subPackage ./pkg/util/regctl/ascii
Building subPackage ./pkg/webhook
buildPhase completed in 2 minutes 48 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
ok  	github.com/wencaiwulue/kubevpn/v2/cmd/kubevpn/cmds	0.071s
--- FAIL: TestConnectionRefuse (0.00s)
    unix_socket_test.go:82: Failed to listen on unix socket /nix/build/nix-build-kubevpn-2.8.1.drv-7646-892843857/3101660020.sock: listen unix /nix/build/nix-build-kubevpn-2.8.1.drv-7646-892843857/3101660020.sock: bind: operation not permitted
FAIL
FAIL	github.com/wencaiwulue/kubevpn/v2/pkg/daemon	0.082s
FAIL</pre>
