From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: 0.0.24 -> 0.0.25
Date: Fri, 05 Jun 2026 16:20:09 +0000
Message-ID: <528484.c4633459456@nixpkgs.nixlore.dev>
In-Reply-To: <528484@nixpkgs.nixlore.dev>
References: <528484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528484#issuecomment-4633459456
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 528484`
Commit: [`6127f94cfdbdfc0dbe30f4b09ccce5af9a09a64c`](https://github.com/NixOS/nixpkgs/commit/6127f94cfdbdfc0dbe30f4b09ccce5af9a09a64c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6127f94cfdbdfc0dbe30f4b09ccce5af9a09a64c..pull/528484/head))
Merge: [`24f1f801d8f3c6e52d3ec9192ae171fadefbe860`](https://github.com/NixOS/nixpkgs/commit/24f1f801d8f3c6e52d3ec9192ae171fadefbe860)

Logs: https://github.com/limwa/nixpkgs-review-gha/actions/runs/27025845368

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- t3code

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- t3code

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- t3code

---

t3code
<pre>(node:15171) Warning: File descriptor 17 opened in unmanaged mode twice
(node:15171) Warning: File descriptor 17 closed but not opened in unmanaged mode
(node:15171) Warning: File descriptor 17 opened in unmanaged mode twice
(node:15171) Warning: File descriptor 17 closed but not opened in unmanaged mode
(node:15171) Warning: File descriptor 17 opened in unmanaged mode twice
(node:15171) Warning: File descriptor 17 closed but not opened in unmanaged mode
(node:15171) Warning: File descriptor 17 opened in unmanaged mode twice
(node:15171) Warning: File descriptor 17 closed but not opened in unmanaged mode
(node:15171) Warning: File descriptor 17 opened in unmanaged mode twice
(node:15171) Warning: File descriptor 17 closed but not opened in unmanaged mode
(node:15171) Warning: File descriptor 17 opened in unmanaged mode twice
(node:15171) Warning: File descriptor 17 closed but not opened in unmanaged mode
(node:15171) Warning: File descriptor 17 opened in unmanaged mode twice
(node:15171) Warning: File descriptor 17 closed but not opened in unmanaged mode
(node:15171) Warning: File descriptor 17 opened in unmanaged mode twice
(node:15171) Warning: File descriptor 17 closed but not opened in unmanaged mode
(node:15171) Warning: File descriptor 17 opened in unmanaged mode twice
(node:15171) Warning: File descriptor 17 closed but not opened in unmanaged mode
Assertion failed: (errno == EINTR), function uv__io_poll, file kqueue.c, line 279.
/nix/store/lb2ws01j72287hxpzcas6hhpfghaacsj-stdenv-darwin/setup: line 1779: 15171 Abort trap: 6              pnpm rebuild --pending &quot;${pnpmInstallFlags[@]}&quot;</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- t3code
