From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] core: init at 0-unstable-2026-10-16
Date: Mon, 10 Nov 2025 05:45:37 +0000
Message-ID: <431137.c3509518284@nixpkgs.nixlore.dev>
In-Reply-To: <431137@nixpkgs.nixlore.dev>
References: <431137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431137#issuecomment-3509518284
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 431137`
Commit: [`0088a49394d70d045aa717ff7fb19b4436c3f63a`](https://github.com/NixOS/nixpkgs/commit/0088a49394d70d045aa717ff7fb19b4436c3f63a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0088a49394d70d045aa717ff7fb19b4436c3f63a..pull/431137/head))
Merge: [`be3c79219d89a29974fb839dc076e9802d268d34`](https://github.com/NixOS/nixpkgs/commit/be3c79219d89a29974fb839dc076e9802d268d34)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/19221706100

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-431137-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/88kzs11nzlyjmsmk9wf7dc9l3gn302fg-core-0-unstable-2025-10-12
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-431137-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sfj18kn3a58vwvf16f5gz8mri3971lfp-core-0-unstable-2025-10-12
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-431137-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vv80zzq2czzbi11p7vz1qhngmvax44jl-core-0-unstable-2025-10-12
```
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
   --&gt; core/src/os/allocator.rs:252:5
    |
252 | /     extern &quot;C&quot; {
253 | |         fn pthread_jit_write_protect_np(value: libc::c_int);
254 | |     }
    | |_____^

error: extern blocks must be unsafe
   --&gt; core/src/os/allocator.rs:268:5
    |
268 | /     extern &quot;C&quot; {
269 | |         fn pthread_jit_write_protect_np(value: libc::c_int);
270 | |     }
    | |_____^

error: could not compile `core` (lib) due to 3 previous errors</pre>
