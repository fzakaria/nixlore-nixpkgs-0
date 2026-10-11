From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openroad: pin to boost192 to fix dbSta segfault
Date: Sun, 11 Oct 2026 14:50:22 +0000
Message-ID: <571439.c6110250430@nixpkgs.nixlore.dev>
In-Reply-To: <571439@nixpkgs.nixlore.dev>
References: <571439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571439#issuecomment-6110250430
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 571439`
Commit: `b858904fd1569dc5a5bf3f4376b9a2a4bf3e68d0`

---
### `x86_64-linux`

  ✅ 2 packages built:

- openroad
- librelane

---
### `aarch64-linux`

  ✅ 2 packages built:

- openroad
- librelane

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- openroad

---

openroad
<pre>cannot build on &#x27;ssh://gaetan@91.224.148.58&#x27;: error: failed to start SSH connection to &#x27;91.224.148.58&#x27;: Warning: Identity file /run/user/1000/agenix/ssh-liberodark not accessible: No such file or directory.
Permission denied, please try again.
Permission denied, please try again.
Received disconnect from 91.224.148.58 port 22:2: Too many authentication failures
Disconnected from 91.224.148.58 port 22
cannot build on &#x27;ssh://glepage@darwin-build-box.nix-community.org&#x27;: error: failed to start SSH connection to &#x27;darwin-build-box.nix-community.org&#x27;: Warning: Identity file /run/user/1000/agenix/ssh-nix-community not accessible: No such file or directory.
glepage@darwin-build-box.nix-community.org: Permission denied (publickey).</pre>
