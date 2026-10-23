From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] dprint: 0.61.1 -> 0.64.1
Date: Fri, 23 Oct 2026 02:14:16 +0000
Message-ID: <577619.r5623142322@nixpkgs.nixlore.dev>
In-Reply-To: <577619@nixpkgs.nixlore.dev>
References: <577619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577619#pullrequestreview-5623142322
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It seems the rustc version in 26.05 is too old for this package version.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 577619`
Commit: `e02f63af215b02e72775ff1cc4842ced9ec014b4`

---
### `x86_64-linux`

  ❌ 15 packages failed to build:

- dprint
- dprint-plugins.dprint-plugin-biome
- dprint-plugins.dprint-plugin-jupyter
- dprint-plugins.dprint-plugin-mago
- dprint-plugins.dprint-plugin-markdown
- dprint-plugins.dprint-plugin-oxc
- dprint-plugins.dprint-plugin-ruff
- dprint-plugins.dprint-plugin-toml
- dprint-plugins.dprint-plugin-typescript
- dprint-plugins.g-plane-malva
- dprint-plugins.g-plane-markup_fmt
- dprint-plugins.g-plane-pretty_graphql
- dprint-plugins.g-plane-pretty_yaml
- dprint-plugins.dprint-plugin-json
- dprint-plugins.dprint-plugin-dockerfile

---

dprint
<pre>  wasmtime-environ@49.0.2 requires rustc 1.96.0
  wasmtime-internal-component-util@49.0.2 requires rustc 1.96.0
  wasmtime-internal-core@49.0.2 requires rustc 1.96.0
  wasmtime-internal-core@49.0.2 requires rustc 1.96.0
  wasmtime-internal-core@49.0.2 requires rustc 1.96.0
  wasmtime-internal-core@49.0.2 requires rustc 1.96.0
  wasmtime-internal-core@49.0.2 requires rustc 1.96.0
  wasmtime-internal-core@49.0.2 requires rustc 1.96.0
  wasmtime-internal-cranelift@49.0.2 requires rustc 1.96.0
  wasmtime-internal-cranelift@49.0.2 requires rustc 1.96.0
  wasmtime-internal-cranelift@49.0.2 requires rustc 1.96.0
  wasmtime-internal-jit-icache-coherence@49.0.2 requires rustc 1.96.0
  wasmtime-internal-unwinder@49.0.2 requires rustc 1.96.0
  wasmtime-internal-unwinder@49.0.2 requires rustc 1.96.0
  wasmtime-internal-unwinder@49.0.2 requires rustc 1.96.0
  wasmtime-internal-versioned-export-macros@49.0.2 requires rustc 1.96.0
Either upgrade rustc or select compatible dependency versions with
`cargo update &lt;name&gt;@&lt;current-ver&gt; --precise &lt;compatible-ver&gt;`
where `&lt;compatible-ver&gt;` is the latest version supporting rustc 1.95.0
</pre>

---
### `aarch64-linux`

  ❌ 15 packages failed to build:

- dprint
- dprint-plugins.dprint-plugin-json
- dprint-plugins.dprint-plugin-jupyter
- dprint-plugins.dprint-plugin-mago
- dprint-plugins.dprint-plugin-markdown
- dprint-plugins.dprint-plugin-oxc
- dprint-plugins.dprint-plugin-ruff
- dprint-plugins.dprint-plugin-toml
- dprint-plugins.dprint-plugin-typescript
- dprint-plugins.g-plane-malva
- dprint-plugins.g-plane-markup_fmt
- dprint-plugins.g-plane-pretty_graphql
- dprint-plugins.g-plane-pretty_yaml
- dprint-plugins.dprint-plugin-biome
- dprint-plugins.dprint-plugin-dockerfile

---

dprint
<pre>  wasmtime-environ@49.0.2 requires rustc 1.96.0
  wasmtime-internal-component-util@49.0.2 requires rustc 1.96.0
  wasmtime-internal-core@49.0.2 requires rustc 1.96.0
  wasmtime-internal-core@49.0.2 requires rustc 1.96.0
  wasmtime-internal-core@49.0.2 requires rustc 1.96.0
  wasmtime-internal-core@49.0.2 requires rustc 1.96.0
  wasmtime-internal-core@49.0.2 requires rustc 1.96.0
  wasmtime-internal-core@49.0.2 requires rustc 1.96.0
  wasmtime-internal-cranelift@49.0.2 requires rustc 1.96.0
  wasmtime-internal-cranelift@49.0.2 requires rustc 1.96.0
  wasmtime-internal-cranelift@49.0.2 requires rustc 1.96.0
  wasmtime-internal-jit-icache-coherence@49.0.2 requires rustc 1.96.0
  wasmtime-internal-unwinder@49.0.2 requires rustc 1.96.0
  wasmtime-internal-unwinder@49.0.2 requires rustc 1.96.0
  wasmtime-internal-unwinder@49.0.2 requires rustc 1.96.0
  wasmtime-internal-versioned-export-macros@49.0.2 requires rustc 1.96.0
Either upgrade rustc or select compatible dependency versions with
`cargo update &lt;name&gt;@&lt;current-ver&gt; --precise &lt;compatible-ver&gt;`
where `&lt;compatible-ver&gt;` is the latest version supporting rustc 1.95.0
</pre>

---
### `aarch64-darwin` (sandbox=true)

  ❌ 15 packages failed to build:

- dprint
- dprint-plugins.dprint-plugin-biome
- dprint-plugins.dprint-plugin-dockerfile
- dprint-plugins.dprint-plugin-json
- dprint-plugins.dprint-plugin-jupyter
- dprint-plugins.dprint-plugin-mago
- dprint-plugins.dprint-plugin-markdown
- dprint-plugins.dprint-plugin-oxc
- dprint-plugins.dprint-plugin-ruff
- dprint-plugins.dprint-plugin-toml
- dprint-plugins.dprint-plugin-typescript
- dprint-plugins.g-plane-malva
- dprint-plugins.g-plane-markup_fmt
- dprint-plugins.g-plane-pretty_graphql
- dprint-plugins.g-plane-pretty_yaml

---

dprint
<pre>  wasmtime-environ@49.0.2 requires rustc 1.96.0
  wasmtime-internal-component-util@49.0.2 requires rustc 1.96.0
  wasmtime-internal-core@49.0.2 requires rustc 1.96.0
  wasmtime-internal-core@49.0.2 requires rustc 1.96.0
  wasmtime-internal-core@49.0.2 requires rustc 1.96.0
  wasmtime-internal-core@49.0.2 requires rustc 1.96.0
  wasmtime-internal-core@49.0.2 requires rustc 1.96.0
  wasmtime-internal-core@49.0.2 requires rustc 1.96.0
  wasmtime-internal-cranelift@49.0.2 requires rustc 1.96.0
  wasmtime-internal-cranelift@49.0.2 requires rustc 1.96.0
  wasmtime-internal-cranelift@49.0.2 requires rustc 1.96.0
  wasmtime-internal-jit-icache-coherence@49.0.2 requires rustc 1.96.0
  wasmtime-internal-unwinder@49.0.2 requires rustc 1.96.0
  wasmtime-internal-unwinder@49.0.2 requires rustc 1.96.0
  wasmtime-internal-unwinder@49.0.2 requires rustc 1.96.0
  wasmtime-internal-versioned-export-macros@49.0.2 requires rustc 1.96.0
Either upgrade rustc or select compatible dependency versions with
`cargo update &lt;name&gt;@&lt;current-ver&gt; --precise &lt;compatible-ver&gt;`
where `&lt;compatible-ver&gt;` is the latest version supporting rustc 1.95.0
</pre>

---
### `aarch64-darwin` (sandbox=false)

  ❌ 15 packages failed to build:

- dprint
- dprint-plugins.dprint-plugin-biome
- dprint-plugins.dprint-plugin-dockerfile
- dprint-plugins.dprint-plugin-json
- dprint-plugins.dprint-plugin-jupyter
- dprint-plugins.dprint-plugin-mago
- dprint-plugins.dprint-plugin-markdown
- dprint-plugins.dprint-plugin-oxc
- dprint-plugins.dprint-plugin-ruff
- dprint-plugins.dprint-plugin-toml
- dprint-plugins.dprint-plugin-typescript
- dprint-plugins.g-plane-malva
- dprint-plugins.g-plane-markup_fmt
- dprint-plugins.g-plane-pretty_graphql
- dprint-plugins.g-plane-pretty_yaml

---

dprint
<pre>  wasmtime-environ@49.0.2 requires rustc 1.96.0
  wasmtime-internal-component-util@49.0.2 requires rustc 1.96.0
  wasmtime-internal-core@49.0.2 requires rustc 1.96.0
  wasmtime-internal-core@49.0.2 requires rustc 1.96.0
  wasmtime-internal-core@49.0.2 requires rustc 1.96.0
  wasmtime-internal-core@49.0.2 requires rustc 1.96.0
  wasmtime-internal-core@49.0.2 requires rustc 1.96.0
  wasmtime-internal-core@49.0.2 requires rustc 1.96.0
  wasmtime-internal-cranelift@49.0.2 requires rustc 1.96.0
  wasmtime-internal-cranelift@49.0.2 requires rustc 1.96.0
  wasmtime-internal-cranelift@49.0.2 requires rustc 1.96.0
  wasmtime-internal-jit-icache-coherence@49.0.2 requires rustc 1.96.0
  wasmtime-internal-unwinder@49.0.2 requires rustc 1.96.0
  wasmtime-internal-unwinder@49.0.2 requires rustc 1.96.0
  wasmtime-internal-unwinder@49.0.2 requires rustc 1.96.0
  wasmtime-internal-versioned-export-macros@49.0.2 requires rustc 1.96.0
Either upgrade rustc or select compatible dependency versions with
`cargo update &lt;name&gt;@&lt;current-ver&gt; --precise &lt;compatible-ver&gt;`
where `&lt;compatible-ver&gt;` is the latest version supporting rustc 1.95.0
</pre>

---

[Built in this run](https://github.com/kachick/nixpkgs-reviewing-workspace/actions/runs/39887655429) (nixpkgs-review 4.0.0)
