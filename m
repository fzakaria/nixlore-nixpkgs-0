From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasm-tools: 1.239.0 -> 1.242.0
Date: Fri, 31 Oct 2025 06:58:45 +0000
Message-ID: <451399.r3402766846@nixpkgs.nixlore.dev>
In-Reply-To: <451399@nixpkgs.nixlore.dev>
References: <451399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451399#pullrequestreview-3402766846
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```console
> ./bin/wasm-tools dump "$(nix build --no-link --print-out-paths nixpkgs/nixos-unstable#dprint-plugins.dprint-plugin-json)/plugin.wasm" | head
     0x0 | 00 61 73 6d | version 1 (Module)
         | 01 00 00 00
     0x8 | 01 90 02    | type section
     0xb | 24          | 36 count
--- rec group 0 (implicit) ---
     0xc | 60 01 7f 00 | [type 0] SubType { is_final: true, supertype_idx: None, composite_type: CompositeType { inner: Func(FuncType { params: [I32], results: [] }), shared: false } }
--- rec group 1 (implicit) ---
    0x10 | 60 01 7f 01 | [type 1] SubType { is_final: true, supertype_idx: None, composite_type: CompositeType { inner: Func(FuncType { params: [I32], results: [I32] }), shared: false } }
         | 7f
--- rec group 2 (implicit) ---
```
LGTM 👍

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 451399`
Commit: `f2c5136235ffa570907c0ba37cc493b5d1ee777e`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wasm-tools

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- wasm-tools

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- wasm-tools

Reviewed-by: kachick <kachick@users.noreply.github.com>
