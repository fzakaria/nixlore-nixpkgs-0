From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] renpy: 8.4.1.25072401 -> 8.5.2.26010301-unstable-2026-03-27; add ulysseszhan as maintainer
Date: Tue, 07 Apr 2026 02:09:20 +0000
Message-ID: <504002.c4196039566@nixpkgs.nixlore.dev>
In-Reply-To: <504002@nixpkgs.nixlore.dev>
References: <504002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504002#issuecomment-4196039566
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504002`
Commit: [`5bedf2b7769e4ff3982f39a8899a361bfddc1d98`](https://github.com/NixOS/nixpkgs/commit/5bedf2b7769e4ff3982f39a8899a361bfddc1d98) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5bedf2b7769e4ff3982f39a8899a361bfddc1d98..pull/504002/head))
Merge: [`7391b5d4140bd5c002f7cc91679b6ab6fd12de32`](https://github.com/NixOS/nixpkgs/commit/7391b5d4140bd5c002f7cc91679b6ab6fd12de32)

Logs: https://github.com/ShadowRZ/nixpkgs-review-gha/actions/runs/24060491663

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- katawa-shoujo-re-engineered
- renpy
- renpyMinimal

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- katawa-shoujo-re-engineered
- renpy
- renpyMinimal

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- katawa-shoujo-re-engineered
- renpy
- renpyMinimal

---

Error logs: `x86_64-darwin`

renpy
<pre>WARNING: The convert command is deprecated in IMv7, use &quot;magick&quot; instead of &quot;convert&quot; or &quot;magick convert&quot;

desktopToDarwinBundle: converting 32x icon to argb
desktopToDarwinBundle: using fallback icon /nix/store/mm5rr1nsq7i2ydc4d9xkdncn3y1s3lzv-renpy-8.5.2.26010301-unstable-2026-03-27/share/icons/hicolor/256x256/apps/renpy.png for size 32@2
desktopToDarwinBundle: using fallback icon /nix/store/mm5rr1nsq7i2ydc4d9xkdncn3y1s3lzv-renpy-8.5.2.26010301-unstable-2026-03-27/share/icons/hicolor/256x256/apps/renpy.png for size 128
desktopToDarwinBundle: using fallback icon /nix/store/mm5rr1nsq7i2ydc4d9xkdncn3y1s3lzv-renpy-8.5.2.26010301-unstable-2026-03-27/share/icons/hicolor/256x256/apps/renpy.png for size 128@2
desktopToDarwinBundle: using fixed icon /nix/store/mm5rr1nsq7i2ydc4d9xkdncn3y1s3lzv-renpy-8.5.2.26010301-unstable-2026-03-27/share/icons/hicolor/256x256/apps/renpy.png for size 256
WARNING: The convert command is deprecated in IMv7, use &quot;magick&quot; instead of &quot;convert&quot; or &quot;magick convert&quot;

desktopToDarwinBundle: using fallback icon /nix/store/mm5rr1nsq7i2ydc4d9xkdncn3y1s3lzv-renpy-8.5.2.26010301-unstable-2026-03-27/share/icons/hicolor/256x256/apps/renpy.png for size 256@2
desktopToDarwinBundle: using fallback icon /nix/store/mm5rr1nsq7i2ydc4d9xkdncn3y1s3lzv-renpy-8.5.2.26010301-unstable-2026-03-27/share/icons/hicolor/256x256/apps/renpy.png for size 512
desktopToDarwinBundle: using fallback icon /nix/store/mm5rr1nsq7i2ydc4d9xkdncn3y1s3lzv-renpy-8.5.2.26010301-unstable-2026-03-27/share/icons/hicolor/256x256/apps/renpy.png for size 512@2
checking for references to /nix/build/nix-17831-3748627806/ in /nix/store/mm5rr1nsq7i2ydc4d9xkdncn3y1s3lzv-renpy-8.5.2.26010301-unstable-2026-03-27...
_: line 2: patchelf: command not found
_: line 2: patchelf: command not found
_: line 2: patchelf: command not found
_: line 2: patchelf: command not found
_: line 2: patchelf: command not found
_: line 2: patchelf: command not found
/nix/store/23cyzw7nqwbs94yg3m0jkimhknwgblgr-stdenv-darwin/setup: line 267: patchELF: command not found</pre>

renpyMinimal
<pre>copying build/lib.macosx-14.0-x86_64-cpython-312/renpy/text/texwrap.cpython-312-darwin.so -&gt; /nix/store/h2308v9zws09dnxnwzix6v1gcpd9nbid-renpy-8.5.2.26010301-unstable-2026-03-27/share/renpy/renpy/text
copying build/lib.macosx-14.0-x86_64-cpython-312/renpy/cslots.cpython-312-darwin.so -&gt; /nix/store/h2308v9zws09dnxnwzix6v1gcpd9nbid-renpy-8.5.2.26010301-unstable-2026-03-27/share/renpy/renpy
copying build/lib.macosx-14.0-x86_64-cpython-312/renpy/style.cpython-312-darwin.so -&gt; /nix/store/h2308v9zws09dnxnwzix6v1gcpd9nbid-renpy-8.5.2.26010301-unstable-2026-03-27/share/renpy/renpy
creating /nix/store/h2308v9zws09dnxnwzix6v1gcpd9nbid-renpy-8.5.2.26010301-unstable-2026-03-27/share/renpy/renpy/gl2
copying build/lib.macosx-14.0-x86_64-cpython-312/renpy/gl2/gl2shader.cpython-312-darwin.so -&gt; /nix/store/h2308v9zws09dnxnwzix6v1gcpd9nbid-renpy-8.5.2.26010301-unstable-2026-03-27/share/renpy/renpy/gl2
copying build/lib.macosx-14.0-x86_64-cpython-312/renpy/gl2/gl2mesh3.cpython-312-darwin.so -&gt; /nix/store/h2308v9zws09dnxnwzix6v1gcpd9nbid-renpy-8.5.2.26010301-unstable-2026-03-27/share/renpy/renpy/gl2
copying build/lib.macosx-14.0-x86_64-cpython-312/renpy/gl2/gl2texture.cpython-312-darwin.so -&gt; /nix/store/h2308v9zws09dnxnwzix6v1gcpd9nbid-renpy-8.5.2.26010301-unstable-2026-03-27/share/renpy/renpy/gl2
copying build/lib.macosx-14.0-x86_64-cpython-312/renpy/gl2/gl2model.cpython-312-darwin.so -&gt; /nix/store/h2308v9zws09dnxnwzix6v1gcpd9nbid-renpy-8.5.2.26010301-unstable-2026-03-27/share/renpy/renpy/gl2
copying build/lib.macosx-14.0-x86_64-cpython-312/renpy/gl2/gl2polygon.cpython-312-darwin.so -&gt; /nix/store/h2308v9zws09dnxnwzix6v1gcpd9nbid-renpy-8.5.2.26010301-unstable-2026-03-27/share/renpy/renpy/gl2
copying build/lib.macosx-14.0-x86_64-cpython-312/renpy/gl2/gl2draw.cpython-312-darwin.so -&gt; /nix/store/h2308v9zws09dnxnwzix6v1gcpd9nbid-renpy-8.5.2.26010301-unstable-2026-03-27/share/renpy/renpy/gl2
copying build/lib.macosx-14.0-x86_64-cpython-312/renpy/gl2/assimp.cpython-312-darwin.so -&gt; /nix/store/h2308v9zws09dnxnwzix6v1gcpd9nbid-renpy-8.5.2.26010301-unstable-2026-03-27/share/renpy/renpy/gl2
copying build/lib.macosx-14.0-x86_64-cpython-312/renpy/gl2/gl2mesh.cpython-312-darwin.so -&gt; /nix/store/h2308v9zws09dnxnwzix6v1gcpd9nbid-renpy-8.5.2.26010301-unstable-2026-03-27/share/renpy/renpy/gl2
copying build/lib.macosx-14.0-x86_64-cpython-312/renpy/gl2/gl2mesh2.cpython-312-darwin.so -&gt; /nix/store/h2308v9zws09dnxnwzix6v1gcpd9nbid-renpy-8.5.2.26010301-unstable-2026-03-27/share/renpy/renpy/gl2
copying build/lib.macosx-14.0-x86_64-cpython-312/renpy/gl2/gl2uniform.cpython-312-darwin.so -&gt; /nix/store/h2308v9zws09dnxnwzix6v1gcpd9nbid-renpy-8.5.2.26010301-unstable-2026-03-27/share/renpy/renpy/gl2
warning: install_lib: byte-compiling is disabled, skipping.

Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/build/nix-17831-3748627805/ in /nix/store/h2308v9zws09dnxnwzix6v1gcpd9nbid-renpy-8.5.2.26010301-unstable-2026-03-27...
/nix/store/23cyzw7nqwbs94yg3m0jkimhknwgblgr-stdenv-darwin/setup: line 267: patchELF: command not found</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- katawa-shoujo-re-engineered
- renpy
- renpyMinimal

---

Error logs: `aarch64-darwin`

renpy
<pre>WARNING: The convert command is deprecated in IMv7, use &quot;magick&quot; instead of &quot;convert&quot; or &quot;magick convert&quot;

desktopToDarwinBundle: converting 32x icon to argb
desktopToDarwinBundle: using fallback icon /nix/store/427qz6ki98c8s1qpzrx63xpgz52xi7l1-renpy-8.5.2.26010301-unstable-2026-03-27/share/icons/hicolor/256x256/apps/renpy.png for size 32@2
desktopToDarwinBundle: using fallback icon /nix/store/427qz6ki98c8s1qpzrx63xpgz52xi7l1-renpy-8.5.2.26010301-unstable-2026-03-27/share/icons/hicolor/256x256/apps/renpy.png for size 128
desktopToDarwinBundle: using fallback icon /nix/store/427qz6ki98c8s1qpzrx63xpgz52xi7l1-renpy-8.5.2.26010301-unstable-2026-03-27/share/icons/hicolor/256x256/apps/renpy.png for size 128@2
desktopToDarwinBundle: using fixed icon /nix/store/427qz6ki98c8s1qpzrx63xpgz52xi7l1-renpy-8.5.2.26010301-unstable-2026-03-27/share/icons/hicolor/256x256/apps/renpy.png for size 256
WARNING: The convert command is deprecated in IMv7, use &quot;magick&quot; instead of &quot;convert&quot; or &quot;magick convert&quot;

desktopToDarwinBundle: using fallback icon /nix/store/427qz6ki98c8s1qpzrx63xpgz52xi7l1-renpy-8.5.2.26010301-unstable-2026-03-27/share/icons/hicolor/256x256/apps/renpy.png for size 256@2
desktopToDarwinBundle: using fallback icon /nix/store/427qz6ki98c8s1qpzrx63xpgz52xi7l1-renpy-8.5.2.26010301-unstable-2026-03-27/share/icons/hicolor/256x256/apps/renpy.png for size 512
desktopToDarwinBundle: using fallback icon /nix/store/427qz6ki98c8s1qpzrx63xpgz52xi7l1-renpy-8.5.2.26010301-unstable-2026-03-27/share/icons/hicolor/256x256/apps/renpy.png for size 512@2
checking for references to /nix/build/nix-46078-2975078798/ in /nix/store/427qz6ki98c8s1qpzrx63xpgz52xi7l1-renpy-8.5.2.26010301-unstable-2026-03-27...
_: line 2: patchelf: command not found
_: line 2: patchelf: command not found
_: line 2: patchelf: command not found
_: line 2: patchelf: command not found
_: line 2: patchelf: command not found
_: line 2: patchelf: command not found
/nix/store/4c9ajc7qmxd8kaanj1c9v0fbi60bn805-stdenv-darwin/setup: line 267: patchELF: command not found</pre>

renpyMinimal
<pre>copying build/lib.macosx-14.0-arm64-cpython-312/renpy/text/texwrap.cpython-312-darwin.so -&gt; /nix/store/k90vsyj59irm6gabkdy9kagbwqvbfp7l-renpy-8.5.2.26010301-unstable-2026-03-27/share/renpy/renpy/text
copying build/lib.macosx-14.0-arm64-cpython-312/renpy/cslots.cpython-312-darwin.so -&gt; /nix/store/k90vsyj59irm6gabkdy9kagbwqvbfp7l-renpy-8.5.2.26010301-unstable-2026-03-27/share/renpy/renpy
copying build/lib.macosx-14.0-arm64-cpython-312/renpy/style.cpython-312-darwin.so -&gt; /nix/store/k90vsyj59irm6gabkdy9kagbwqvbfp7l-renpy-8.5.2.26010301-unstable-2026-03-27/share/renpy/renpy
creating /nix/store/k90vsyj59irm6gabkdy9kagbwqvbfp7l-renpy-8.5.2.26010301-unstable-2026-03-27/share/renpy/renpy/gl2
copying build/lib.macosx-14.0-arm64-cpython-312/renpy/gl2/gl2shader.cpython-312-darwin.so -&gt; /nix/store/k90vsyj59irm6gabkdy9kagbwqvbfp7l-renpy-8.5.2.26010301-unstable-2026-03-27/share/renpy/renpy/gl2
copying build/lib.macosx-14.0-arm64-cpython-312/renpy/gl2/gl2mesh3.cpython-312-darwin.so -&gt; /nix/store/k90vsyj59irm6gabkdy9kagbwqvbfp7l-renpy-8.5.2.26010301-unstable-2026-03-27/share/renpy/renpy/gl2
copying build/lib.macosx-14.0-arm64-cpython-312/renpy/gl2/gl2texture.cpython-312-darwin.so -&gt; /nix/store/k90vsyj59irm6gabkdy9kagbwqvbfp7l-renpy-8.5.2.26010301-unstable-2026-03-27/share/renpy/renpy/gl2
copying build/lib.macosx-14.0-arm64-cpython-312/renpy/gl2/gl2model.cpython-312-darwin.so -&gt; /nix/store/k90vsyj59irm6gabkdy9kagbwqvbfp7l-renpy-8.5.2.26010301-unstable-2026-03-27/share/renpy/renpy/gl2
copying build/lib.macosx-14.0-arm64-cpython-312/renpy/gl2/gl2polygon.cpython-312-darwin.so -&gt; /nix/store/k90vsyj59irm6gabkdy9kagbwqvbfp7l-renpy-8.5.2.26010301-unstable-2026-03-27/share/renpy/renpy/gl2
copying build/lib.macosx-14.0-arm64-cpython-312/renpy/gl2/gl2draw.cpython-312-darwin.so -&gt; /nix/store/k90vsyj59irm6gabkdy9kagbwqvbfp7l-renpy-8.5.2.26010301-unstable-2026-03-27/share/renpy/renpy/gl2
copying build/lib.macosx-14.0-arm64-cpython-312/renpy/gl2/assimp.cpython-312-darwin.so -&gt; /nix/store/k90vsyj59irm6gabkdy9kagbwqvbfp7l-renpy-8.5.2.26010301-unstable-2026-03-27/share/renpy/renpy/gl2
copying build/lib.macosx-14.0-arm64-cpython-312/renpy/gl2/gl2mesh.cpython-312-darwin.so -&gt; /nix/store/k90vsyj59irm6gabkdy9kagbwqvbfp7l-renpy-8.5.2.26010301-unstable-2026-03-27/share/renpy/renpy/gl2
copying build/lib.macosx-14.0-arm64-cpython-312/renpy/gl2/gl2mesh2.cpython-312-darwin.so -&gt; /nix/store/k90vsyj59irm6gabkdy9kagbwqvbfp7l-renpy-8.5.2.26010301-unstable-2026-03-27/share/renpy/renpy/gl2
copying build/lib.macosx-14.0-arm64-cpython-312/renpy/gl2/gl2uniform.cpython-312-darwin.so -&gt; /nix/store/k90vsyj59irm6gabkdy9kagbwqvbfp7l-renpy-8.5.2.26010301-unstable-2026-03-27/share/renpy/renpy/gl2
warning: install_lib: byte-compiling is disabled, skipping.

Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/build/nix-46078-2975078797/ in /nix/store/k90vsyj59irm6gabkdy9kagbwqvbfp7l-renpy-8.5.2.26010301-unstable-2026-03-27...
/nix/store/4c9ajc7qmxd8kaanj1c9v0fbi60bn805-stdenv-darwin/setup: line 267: patchELF: command not found</pre>
