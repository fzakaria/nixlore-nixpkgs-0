From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.openssh: fix build
Date: Sat, 11 Oct 2025 01:46:28 +0000
Message-ID: <450865.c3392729608@nixpkgs.nixlore.dev>
In-Reply-To: <450865@nixpkgs.nixlore.dev>
References: <450865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450865#issuecomment-3392729608
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 450865 --package pkgsStatic.openssh`
Commit: `192545a4d0719a90421303d7ae70f2e7631ebf3c`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pkgsStatic.openssh

---
### `aarch64-linux`

  :x: 1 package failed to build:

- pkgsStatic.openssh

---
### `x86_64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- pkgsStatic.openssh

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- pkgsStatic.openssh

---

Error logs: `aarch64-linux`

pkgsStatic.openssh
<pre>shrinking /nix/store/d5v6hizz3nq190sf5v7y746b7dky68hz-openssh-static-aarch64-unknown-linux-musl-10.0p2/bin/sshd
shrinking /nix/store/d5v6hizz3nq190sf5v7y746b7dky68hz-openssh-static-aarch64-unknown-linux-musl-10.0p2/bin/ssh-keyscan
shrinking /nix/store/d5v6hizz3nq190sf5v7y746b7dky68hz-openssh-static-aarch64-unknown-linux-musl-10.0p2/bin/scp
shrinking /nix/store/d5v6hizz3nq190sf5v7y746b7dky68hz-openssh-static-aarch64-unknown-linux-musl-10.0p2/bin/ssh-keygen
shrinking /nix/store/d5v6hizz3nq190sf5v7y746b7dky68hz-openssh-static-aarch64-unknown-linux-musl-10.0p2/bin/ssh-agent
shrinking /nix/store/d5v6hizz3nq190sf5v7y746b7dky68hz-openssh-static-aarch64-unknown-linux-musl-10.0p2/bin/ssh-add
shrinking /nix/store/d5v6hizz3nq190sf5v7y746b7dky68hz-openssh-static-aarch64-unknown-linux-musl-10.0p2/bin/ssh
shrinking /nix/store/d5v6hizz3nq190sf5v7y746b7dky68hz-openssh-static-aarch64-unknown-linux-musl-10.0p2/bin/sftp
shrinking /nix/store/d5v6hizz3nq190sf5v7y746b7dky68hz-openssh-static-aarch64-unknown-linux-musl-10.0p2/libexec/ssh-pkcs11-helper
shrinking /nix/store/d5v6hizz3nq190sf5v7y746b7dky68hz-openssh-static-aarch64-unknown-linux-musl-10.0p2/libexec/sftp-server
shrinking /nix/store/d5v6hizz3nq190sf5v7y746b7dky68hz-openssh-static-aarch64-unknown-linux-musl-10.0p2/libexec/ssh-sk-helper
shrinking /nix/store/d5v6hizz3nq190sf5v7y746b7dky68hz-openssh-static-aarch64-unknown-linux-musl-10.0p2/libexec/ssh-keysign
shrinking /nix/store/d5v6hizz3nq190sf5v7y746b7dky68hz-openssh-static-aarch64-unknown-linux-musl-10.0p2/libexec/sshd-auth
shrinking /nix/store/d5v6hizz3nq190sf5v7y746b7dky68hz-openssh-static-aarch64-unknown-linux-musl-10.0p2/libexec/sshd-session
checking for references to /build/ in /nix/store/d5v6hizz3nq190sf5v7y746b7dky68hz-openssh-static-aarch64-unknown-linux-musl-10.0p2...
gzipping man pages under /nix/store/d5v6hizz3nq190sf5v7y746b7dky68hz-openssh-static-aarch64-unknown-linux-musl-10.0p2/share/man/
patching script interpreter paths in /nix/store/d5v6hizz3nq190sf5v7y746b7dky68hz-openssh-static-aarch64-unknown-linux-musl-10.0p2
/nix/store/d5v6hizz3nq190sf5v7y746b7dky68hz-openssh-static-aarch64-unknown-linux-musl-10.0p2/bin/ssh-copy-id: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/ld6fjsa95cr6kqdxby9maj0ag8fd7pis-bash-interactive-static-aarch64-unknown-linux-musl-5.3p3/bin/sh&quot;
stripping (with command aarch64-unknown-linux-musl-strip and flags -S -p) in  /nix/store/d5v6hizz3nq190sf5v7y746b7dky68hz-openssh-static-aarch64-unknown-linux-musl-10.0p2/libexec /nix/store/d5v6hizz3nq190sf5v7y746b7dky68hz-openssh-static-aarch64-unknown-linux-musl-10.0p2/bin
Running phase: installCheckPhase</pre>
