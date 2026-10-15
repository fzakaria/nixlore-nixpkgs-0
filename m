From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/6]_cosh:_0.4.0_=E2=86=92_0.4.1;_vimPlugins.cosh:_i?= =?utf-8?q?nit_at_0.4.1?=
Date: Thu, 15 Oct 2026 23:02:39 +0000
Message-ID: <574272.c6204080470@nixpkgs.nixlore.dev>
In-Reply-To: <574272@nixpkgs.nixlore.dev>
References: <574272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574272#issuecomment-6204080470
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 574272`
Commit: `2149c738990df72650a567f6f0e9f945ac32373a`

---
### `x86_64-linux`

  ✅ 2 packages built:

- cosh
- vimPlugins.cosh

---
### `aarch64-linux`

  ✅ 2 packages built:

- cosh
- vimPlugins.cosh

---
### `aarch64-darwin`

  ❌ 2 packages failed to build:

- cosh
- vimPlugins.cosh

---

cosh
<pre>   --&gt; /nix/var/nix/builds/nix-96576-2189029165/cosh-0.4.1-vendor/source-registry-0/epoll-4.3.3/src/lib.rs:154:24
    |
154 |     unsafe { cvt(libc::epoll_ctl(epfd, op as i32, fd, e))? };
    |                        ^^^^^^^^^ not found in `libc`

error[E0425]: cannot find function `epoll_wait` in crate `libc`
   --&gt; /nix/var/nix/builds/nix-96576-2189029165/cosh-0.4.1-vendor/source-registry-0/epoll-4.3.3/src/lib.rs:166:19
    |
166 |         cvt(libc::epoll_wait(
    |                   ^^^^^^^^^^ not found in `libc`

error[E0425]: cannot find type `epoll_event` in crate `libc`
   --&gt; /nix/var/nix/builds/nix-96576-2189029165/cosh-0.4.1-vendor/source-registry-0/epoll-4.3.3/src/lib.rs:168:44
    |
168 |             buf.as_mut_ptr() as *mut libc::epoll_event,
    |                                            ^^^^^^^^^^^ not found in `libc`

For more information about this error, try `rustc --explain E0425`.
error: could not compile `epoll` (lib) due to 19 previous errors
warning: build failed, waiting for other jobs to finish...</pre>
