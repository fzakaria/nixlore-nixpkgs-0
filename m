From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] core: init at 0-unstable-2026-10-16
Date: Tue, 05 Aug 2025 11:20:59 +0000
Message-ID: <431137.c3154789623@nixpkgs.nixlore.dev>
In-Reply-To: <431137@nixpkgs.nixlore.dev>
References: <431137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431137#issuecomment-3154789623
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 431137`

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/16748361235

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- core

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- core

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- core

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- core

---

Error logs: `aarch64-darwin`

core
<pre>13 | |     }
   | |_____^

error: extern blocks must be unsafe
   --> core/src/os/allocator.rs:252:5
    |
252 | /     extern "C" {
253 | |         fn pthread_jit_write_protect_np(value: libc::c_int);
254 | |     }
    | |_____^

error: extern blocks must be unsafe
   --> core/src/os/allocator.rs:268:5
    |
268 | /     extern "C" {
269 | |         fn pthread_jit_write_protect_np(value: libc::c_int);
270 | |     }
    | |_____^

error: could not compile `core` (lib) due to 3 previous errors</pre>
