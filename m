From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: 0.142.5 -> 0.144.0
Date: Fri, 10 Jul 2026 04:42:38 +0000
Message-ID: <540123.c4932059124@nixpkgs.nixlore.dev>
In-Reply-To: <540123@nixpkgs.nixlore.dev>
References: <540123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540123#issuecomment-4932059124
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 540123`
Commit: `51565cb80f9eda1e9a542cde5744fcbb6f6cf68f`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- codex
- t3code

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- codex
- t3code

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- t3code

  :white_check_mark: 1 package built:

- codex

---

t3code
<pre>(node:96867) Warning: File descriptor 19 opened in unmanaged mode twice
(node:96867) Warning: File descriptor 19 closed but not opened in unmanaged mode
(node:96867) Warning: File descriptor 19 opened in unmanaged mode twice
(node:96867) Warning: File descriptor 19 closed but not opened in unmanaged mode
(node:96867) Warning: File descriptor 19 opened in unmanaged mode twice
(node:96867) Warning: File descriptor 19 closed but not opened in unmanaged mode
(node:96867) Warning: File descriptor 19 opened in unmanaged mode twice
(node:96867) Warning: File descriptor 19 closed but not opened in unmanaged mode
(node:96867) Warning: File descriptor 19 opened in unmanaged mode twice
(node:96867) Warning: File descriptor 19 closed but not opened in unmanaged mode
(node:96867) Warning: File descriptor 19 opened in unmanaged mode twice
(node:96867) Warning: File descriptor 19 closed but not opened in unmanaged mode
(node:96867) Warning: File descriptor 19 opened in unmanaged mode twice
(node:96867) Warning: File descriptor 19 closed but not opened in unmanaged mode
(node:96867) Warning: File descriptor 19 opened in unmanaged mode twice
(node:96867) Warning: File descriptor 19 closed but not opened in unmanaged mode
(node:96867) Warning: File descriptor 19 opened in unmanaged mode twice
(node:96867) Warning: File descriptor 19 closed but not opened in unmanaged mode
Assertion failed: (errno == EINTR), function uv__io_poll, file kqueue.c, line 279.
/nix/store/lf4hpkcii6gxgh6xnvxcb24b8qdkfwg2-stdenv-darwin/setup: line 278: 96867 Abort trap: 6              pnpm rebuild --pending &quot;${pnpmInstallFlags[@]}&quot; --filter &#x27;!@t3tools/monorepo&#x27;</pre>

t3code is just a transient error that happens all the time
