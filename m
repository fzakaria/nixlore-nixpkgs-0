From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] matrix-authentication-service: 1.26.0 -> 1.27.0
Date: Thu, 15 Oct 2026 10:40:25 +0000
Message-ID: <574344.c6190154380@nixpkgs.nixlore.dev>
In-Reply-To: <574344@nixpkgs.nixlore.dev>
References: <574344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574344#issuecomment-6190154380
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 574344`
Commit: `2cb0af62bb38b6c8030d30a5a32e588e9591fe4b`

---
### `aarch64-linux`

  :x: 1 package failed to build:

- matrix-authentication-service

---

matrix-authentication-service
<pre>  wasmtime-internal-core@49.0.2 requires rustc 1.96.0
  wasmtime-internal-core@49.0.2 requires rustc 1.96.0
  wasmtime-internal-core@49.0.2 requires rustc 1.96.0
  wasmtime-internal-core@49.0.2 requires rustc 1.96.0
  wasmtime-internal-core@49.0.2 requires rustc 1.96.0
  wasmtime-internal-cranelift@49.0.2 requires rustc 1.96.0
  wasmtime-internal-cranelift@49.0.2 requires rustc 1.96.0
  wasmtime-internal-cranelift@49.0.2 requires rustc 1.96.0
  wasmtime-internal-fiber@49.0.2 requires rustc 1.96.0
  wasmtime-internal-fiber@49.0.2 requires rustc 1.96.0
  wasmtime-internal-fiber@49.0.2 requires rustc 1.96.0
  wasmtime-internal-jit-icache-coherence@49.0.2 requires rustc 1.96.0
  wasmtime-internal-unwinder@49.0.2 requires rustc 1.96.0
  wasmtime-internal-unwinder@49.0.2 requires rustc 1.96.0
  wasmtime-internal-unwinder@49.0.2 requires rustc 1.96.0
  wasmtime-internal-versioned-export-macros@49.0.2 requires rustc 1.96.0
Either upgrade rustc or select compatible dependency versions with
`cargo update &lt;name&gt;@&lt;current-ver&gt; --precise &lt;compatible-ver&gt;`
where `&lt;compatible-ver&gt;` is the latest version supporting rustc 1.95.0
</pre>
