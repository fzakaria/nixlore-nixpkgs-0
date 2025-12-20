From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_dee:_1.2.7+17.10.20170616-4ubuntu3_=E2=86=92_1.?= =?utf-8?q?2.7+17.10.20170616-8build1?=
Date: Sat, 20 Dec 2025 15:23:45 +0000
Message-ID: <472445.c3677897011@nixpkgs.nixlore.dev>
In-Reply-To: <472445@nixpkgs.nixlore.dev>
References: <472445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472445#issuecomment-3677897011
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 472445`
Commit: `661442fd0944edefc12a1bd045d4f89b0bbb845b`

---
### `x86_64-linux`

  :white_check_mark: 11 packages built:

- dee
- dee.dev
- dee.py
- discord
- discord-canary
- discord-development
- discord-ptb
- grsync
- libunity
- libunity.dev
- libunity.py

---

Also tested build on `master` with:
```bash
nix-build --expr 'with import ./. {}; dee.override { stdenv = gcc15Stdenv; }'
```
and on current `staging-next`
