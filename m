From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-25.05] pixi-pack: 0.6.2 -> 0.7.4
Date: Sat, 25 Oct 2025 17:53:56 +0000
Message-ID: <455591.c3446970502@nixpkgs.nixlore.dev>
In-Reply-To: <455591@nixpkgs.nixlore.dev>
References: <455591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455591#issuecomment-3446970502
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 455591  --build-args='-L'`
Commit: [`7e7c3fd153baf67c3eca50b739f873cd309549c0`](https://github.com/NixOS/nixpkgs/commit/7e7c3fd153baf67c3eca50b739f873cd309549c0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7e7c3fd153baf67c3eca50b739f873cd309549c0..pull/455591/head))
Merge: [`85309477532f28d446929a1b377906c381c3e921`](https://github.com/NixOS/nixpkgs/commit/85309477532f28d446929a1b377906c381c3e921)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/18806417750

---
### `x86_64-linux`

  :x: 1 package failed to build:

- pixi-pack

---

Error logs: `x86_64-linux`

pixi-pack
<pre>  uv-python@0.0.1 requires rustc 1.88
  uv-python@0.0.1 requires rustc 1.88
  uv-python@0.0.1 requires rustc 1.88
  uv-redacted@0.0.1 requires rustc 1.88
  uv-requirements-txt@0.0.1 requires rustc 1.88
  uv-resolver@0.0.1 requires rustc 1.88
  uv-small-str@0.0.1 requires rustc 1.88
  uv-state@0.0.1 requires rustc 1.88
  uv-static@0.0.1 requires rustc 1.88
  uv-torch@0.1.0 requires rustc 1.88
  uv-trampoline-builder@0.0.1 requires rustc 1.88
  uv-types@0.0.1 requires rustc 1.88
  uv-version@0.8.22 requires rustc 1.88
  uv-virtualenv@0.0.4 requires rustc 1.88
  uv-warnings@0.0.1 requires rustc 1.88
  uv-workspace@0.0.1 requires rustc 1.88
Either upgrade rustc or select compatible dependency versions with
`cargo update &lt;name&gt;@&lt;current-ver&gt; --precise &lt;compatible-ver&gt;`
where `&lt;compatible-ver&gt;` is the latest version supporting rustc 1.86.0
</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- pixi-pack

---

Error logs: `aarch64-linux`

pixi-pack
<pre>  uv-python@0.0.1 requires rustc 1.88
  uv-python@0.0.1 requires rustc 1.88
  uv-python@0.0.1 requires rustc 1.88
  uv-redacted@0.0.1 requires rustc 1.88
  uv-requirements-txt@0.0.1 requires rustc 1.88
  uv-resolver@0.0.1 requires rustc 1.88
  uv-small-str@0.0.1 requires rustc 1.88
  uv-state@0.0.1 requires rustc 1.88
  uv-static@0.0.1 requires rustc 1.88
  uv-torch@0.1.0 requires rustc 1.88
  uv-trampoline-builder@0.0.1 requires rustc 1.88
  uv-types@0.0.1 requires rustc 1.88
  uv-version@0.8.22 requires rustc 1.88
  uv-virtualenv@0.0.4 requires rustc 1.88
  uv-warnings@0.0.1 requires rustc 1.88
  uv-workspace@0.0.1 requires rustc 1.88
Either upgrade rustc or select compatible dependency versions with
`cargo update &lt;name&gt;@&lt;current-ver&gt; --precise &lt;compatible-ver&gt;`
where `&lt;compatible-ver&gt;` is the latest version supporting rustc 1.86.0
</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- pixi-pack

---

Error logs: `x86_64-darwin`

pixi-pack
<pre>  uv-python@0.0.1 requires rustc 1.88
  uv-python@0.0.1 requires rustc 1.88
  uv-python@0.0.1 requires rustc 1.88
  uv-redacted@0.0.1 requires rustc 1.88
  uv-requirements-txt@0.0.1 requires rustc 1.88
  uv-resolver@0.0.1 requires rustc 1.88
  uv-small-str@0.0.1 requires rustc 1.88
  uv-state@0.0.1 requires rustc 1.88
  uv-static@0.0.1 requires rustc 1.88
  uv-torch@0.1.0 requires rustc 1.88
  uv-trampoline-builder@0.0.1 requires rustc 1.88
  uv-types@0.0.1 requires rustc 1.88
  uv-version@0.8.22 requires rustc 1.88
  uv-virtualenv@0.0.4 requires rustc 1.88
  uv-warnings@0.0.1 requires rustc 1.88
  uv-workspace@0.0.1 requires rustc 1.88
Either upgrade rustc or select compatible dependency versions with
`cargo update &lt;name&gt;@&lt;current-ver&gt; --precise &lt;compatible-ver&gt;`
where `&lt;compatible-ver&gt;` is the latest version supporting rustc 1.86.0
</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- pixi-pack

---

Error logs: `aarch64-darwin`

pixi-pack
<pre>  uv-python@0.0.1 requires rustc 1.88
  uv-python@0.0.1 requires rustc 1.88
  uv-python@0.0.1 requires rustc 1.88
  uv-redacted@0.0.1 requires rustc 1.88
  uv-requirements-txt@0.0.1 requires rustc 1.88
  uv-resolver@0.0.1 requires rustc 1.88
  uv-small-str@0.0.1 requires rustc 1.88
  uv-state@0.0.1 requires rustc 1.88
  uv-static@0.0.1 requires rustc 1.88
  uv-torch@0.1.0 requires rustc 1.88
  uv-trampoline-builder@0.0.1 requires rustc 1.88
  uv-types@0.0.1 requires rustc 1.88
  uv-version@0.8.22 requires rustc 1.88
  uv-virtualenv@0.0.4 requires rustc 1.88
  uv-warnings@0.0.1 requires rustc 1.88
  uv-workspace@0.0.1 requires rustc 1.88
Either upgrade rustc or select compatible dependency versions with
`cargo update &lt;name&gt;@&lt;current-ver&gt; --precise &lt;compatible-ver&gt;`
where `&lt;compatible-ver&gt;` is the latest version supporting rustc 1.86.0
</pre>
