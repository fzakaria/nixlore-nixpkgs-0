From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.225.13 -> 0.226.4
Date: Wed, 04 Mar 2026 18:21:49 +0000
Message-ID: <496618.c3999324559@nixpkgs.nixlore.dev>
In-Reply-To: <496618@nixpkgs.nixlore.dev>
References: <496618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496618#issuecomment-3999324559
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 496618`
Commit: `7b92684728135a0890745f35ed20fa16d80feb08`

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- zed-editor
- zed-editor.remote_server

---

Error logs: `aarch64-darwin`

zed-editor
<pre>^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ a deprecated license identifier was used
2026-03-04 18:19:46.859474 +00:00:00 [ERROR] failed to parse license &#x27;GPL-2.0-with-GCC-exception&#x27; into a valid expression: GPL-2.0-with-GCC-exception
^^^^^^^^^^^^^^^^^^^^^^^^^^ a deprecated license identifier was used
2026-03-04 18:19:46.866138 +00:00:00 [ERROR] failed to parse license &#x27;GPL-2.0-with-bison-exception&#x27; into a valid expression: GPL-2.0-with-bison-exception
^^^^^^^^^^^^^^^^^^^^^^^^^^^^ a deprecated license identifier was used
2026-03-04 18:19:46.887689 +00:00:00 [ERROR] failed to parse license &#x27;GPL-3.0-with-autoconf-exception&#x27; into a valid expression: GPL-3.0-with-autoconf-exception
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ a deprecated license identifier was used
2026-03-04 18:19:54.983396 +00:00:00 [ERROR] failed to parse license &#x27;GPL-2.0&#x27; into a valid expression: GPL-2.0
^^^^^^^ a deprecated license identifier was used
+ set +x
generate-licenses completed. See /nix/var/nix/b/0cnraswp36jvv9qlgv2dfzi4il/source/assets/licenses.md
cargoBuildHook flags: -j 12 --target aarch64-apple-darwin --offline --profile release --features=gpui/runtime_shaders --package=zed --package=cli --package=remote_server
error: failed to select a version for `gpui`.
    ... required by package `remote_server v0.1.0 (/nix/var/nix/b/0cnraswp36jvv9qlgv2dfzi4il/source/crates/remote_server)`
versions that meet the requirements `*` (locked to 0.2.2) are: 0.2.2

package `remote_server` depends on `gpui` with feature `runtime_shaders` but `gpui` does not have that feature.

failed to select a version for `gpui` which could resolve this conflict</pre>
