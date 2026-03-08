From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gvfs:_1.58.1_=E2=86=92_1.58.2?=
Date: Sun, 08 Mar 2026 01:42:14 +0000
Message-ID: <497534.c4017919951@nixpkgs.nixlore.dev>
In-Reply-To: <497534@nixpkgs.nixlore.dev>
References: <497534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497534#issuecomment-4017919951
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`calls` builds fine here (`/nix/store/w24x35ydirz1j5gzks4p2jygr80y41jx-calls-49.1.1`), I think this is a ubuntu-specific build failure similar to https://github.com/NixOS/nixpkgs/issues/472331 where user namespaces creation is [restricted](https://ubuntu.com/blog/ubuntu-23-10-restricted-unprivileged-user-namespaces).
