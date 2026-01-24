From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cagent: init at 1.19.0
Date: Sat, 24 Jan 2026 17:28:11 +0000
Message-ID: <479102.c3795180688@nixpkgs.nixlore.dev>
In-Reply-To: <479102@nixpkgs.nixlore.dev>
References: <479102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479102#issuecomment-3795180688
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 479102`
Commit: `6e8c8d25e1d9810ec0ce3a82f717886ff60941e2`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cagent

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cagent

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- cagent

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- cagent

---

Error logs: `x86_64-darwin`

cagent
<pre>Building subPackage ./pkg/tui/page/chat
Building subPackage ./pkg/tui/service
Building subPackage ./pkg/tui/styles
Building subPackage ./pkg/tui/types
Building subPackage ./pkg/useragent
Building subPackage ./pkg/version
buildPhase completed in 8 minutes 4 seconds
Running phase: installPhase
Running phase: fixupPhase
checking for references to /nix/var/nix/builds/nix-6242-3245086742/ in /nix/store/7i2igmz0if1xaf44z83zdlb4s8mzqnwm-cagent-1.19.0...
patching script interpreter paths in /nix/store/7i2igmz0if1xaf44z83zdlb4s8mzqnwm-cagent-1.19.0
stripping (with command strip and flags -S) in  /nix/store/7i2igmz0if1xaf44z83zdlb4s8mzqnwm-cagent-1.19.0/bin
Running phase: installCheckPhase
Executing versionCheckPhase
Did not find version 1.19.0 in the output of the command /nix/store/7i2igmz0if1xaf44z83zdlb4s8mzqnwm-cagent-1.19.0/bin/cagent version
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
        modernc.org/libc@v1.66.10/honnef.co/go/netdb/netdb.go:700 +0x713</pre>
