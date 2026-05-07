From: "ggreif" <ggreif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wabt: 1.0.40 -> 1.0.41
Date: Thu, 07 May 2026 15:19:48 +0000
Message-ID: <517726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517726
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Brings in [WebAssembly/wabt#2744](https://github.com/WebAssembly/wabt/pull/2744) (`return_call_indirect` validator under `table64`), released upstream as 1.0.41 today.

Three packages rebuild: `diffoscope`, `wabt`, plus its closure.

## Things done

- Built on platform:
  - [x] aarch64-darwin
- [ ] Ran `nixpkgs-review`
- [x] Tested basic functionality (`wasm-validate --enable-tail-call --enable-memory64` against a memory64 binary using `return_call_indirect`)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/517726
base-commit: 309ba7137721c34fd85269b9fca849fbe0f6862f
