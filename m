From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] u-root: 0.15.0-unstable-2026-02-12 -> 0.16.0
Date: Tue, 07 Apr 2026 15:27:26 +0000
Message-ID: <506941.c4200165858@nixpkgs.nixlore.dev>
In-Reply-To: <506941@nixpkgs.nixlore.dev>
References: <506941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506941#issuecomment-4200165858
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 506941`
Commit: [`9ec3e45cd764734d3d7d80ebb2b74a142d1daef1`](https://github.com/NixOS/nixpkgs/commit/9ec3e45cd764734d3d7d80ebb2b74a142d1daef1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9ec3e45cd764734d3d7d80ebb2b74a142d1daef1..pull/506941/head))
Merge: [`22cdba8fd0880bca2526d19e9884a49ab5162a40`](https://github.com/NixOS/nixpkgs/commit/22cdba8fd0880bca2526d19e9884a49ab5162a40)

Logs: https://github.com/drupol/nixpkgs-review-gha/actions/runs/24089052847

---
### `x86_64-linux`

  :x: 1 package failed to build:

- u-root

  :white_check_mark: 1 package built:

- u-root-cmds

---

Error logs: `x86_64-linux`

u-root
<pre>io.copyBuffer({0x8cee80, 0x1598ebefcba0}, {0x8ce898, 0x1598ebf02058}, {0x0, 0x0, 0x0})
	/nix/store/ckcq2mj8zk0drhaaacy6mp9d924hnr4m-go-1.26.1/share/go/src/io/io.go:415 +0x151
io.Copy(...)
	/nix/store/ckcq2mj8zk0drhaaacy6mp9d924hnr4m-go-1.26.1/share/go/src/io/io.go:388
os.genericWriteTo(0x1598ebf02058?, {0x8cee80?, 0x1598ebefcba0?})
	/nix/store/ckcq2mj8zk0drhaaacy6mp9d924hnr4m-go-1.26.1/share/go/src/os/file.go:295 +0x35
os.(*File).WriteTo(0x1598ebf02058, {0x8cee80, 0x1598ebefcba0})
	/nix/store/ckcq2mj8zk0drhaaacy6mp9d924hnr4m-go-1.26.1/share/go/src/os/file.go:273 +0x9c
io.copyBuffer({0x8cee80, 0x1598ebefcba0}, {0x8ce918, 0x1598ebf02058}, {0x0, 0x0, 0x0})
	/nix/store/ckcq2mj8zk0drhaaacy6mp9d924hnr4m-go-1.26.1/share/go/src/io/io.go:411 +0x9d
io.Copy(...)
	/nix/store/ckcq2mj8zk0drhaaacy6mp9d924hnr4m-go-1.26.1/share/go/src/io/io.go:388
os/exec.(*Cmd).writerDescriptor.func1()
	/nix/store/ckcq2mj8zk0drhaaacy6mp9d924hnr4m-go-1.26.1/share/go/src/os/exec/exec.go:602 +0x34
os/exec.(*Cmd).Start.func2(0x1598ebecb770?)
	/nix/store/ckcq2mj8zk0drhaaacy6mp9d924hnr4m-go-1.26.1/share/go/src/os/exec/exec.go:757 +0x2c
created by os/exec.(*Cmd).Start in goroutine 95
	/nix/store/ckcq2mj8zk0drhaaacy6mp9d924hnr4m-go-1.26.1/share/go/src/os/exec/exec.go:756 +0x92e
FAIL	github.com/u-root/u-root	600.139s
FAIL</pre>

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- u-root
- u-root-cmds
