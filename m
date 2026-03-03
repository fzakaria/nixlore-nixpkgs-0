From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] geogram: 1.9.2 -> 1.9.9
Date: Tue, 03 Mar 2026 14:56:51 +0000
Message-ID: <496232.c3991622355@nixpkgs.nixlore.dev>
In-Reply-To: <496232@nixpkgs.nixlore.dev>
References: <496232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496232#issuecomment-3991622355
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 496232`
Commit: [`5be0e3788c56dbb802917b52c9985ff1edf911cb`](https://github.com/NixOS/nixpkgs/commit/5be0e3788c56dbb802917b52c9985ff1edf911cb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5be0e3788c56dbb802917b52c9985ff1edf911cb..pull/496232/head))
Merge: [`90a2365daf30d9844797a837b4d086bd2e65957c`](https://github.com/NixOS/nixpkgs/commit/90a2365daf30d9844797a837b4d086bd2e65957c)

Logs: https://github.com/hesiod/nixpkgs-review-gha/actions/runs/22628357358

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- geogram
- geogram.dev
- geogram.doc
- geogram.lib
- libmeshb
- rply

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- geogram
- geogram.dev
- geogram.doc
- geogram.lib

  :white_check_mark: 2 packages built:

- libmeshb
- rply

---

Error logs: `aarch64-linux`

geogram
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/krdrv0j26yfdd33g5n888fv1mlnk9ydq-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/a502ndylg6gnisy07f4qy4j3ph2qg5wk-replace-bundled-zlib.patch
patching file src/lib/geogram/third_party/CMakeLists.txt
Hunk #1 succeeded at 62 with fuzz 1.
patching file src/lib/geogram/CMakeLists.txt
Hunk #1 succeeded at 109 with fuzz 1.
patching file src/lib/geogram/third_party/CMakeLists.txt
Hunk #1 succeeded at 91 (offset -1 lines).
applying patch /nix/store/vqawgq675h9zjy5m2aalbq74d7dpp7s5-cmake-fix-link-libraries.patch
patching file src/lib/geogram/CMakeLists.txt
substituteStream() in derivation geogram-1.9.8: ERROR: pattern -m64 doesn&#x27;t match anything in file &#x27;cmake/platforms/Android-generic/config.cmake&#x27;</pre>
