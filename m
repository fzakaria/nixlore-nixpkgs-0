From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 2048-qt: init at 0.1.6
Date: Sat, 27 Sep 2025 16:16:30 +0000
Message-ID: <446127.c3341892186@nixpkgs.nixlore.dev>
In-Reply-To: <446127@nixpkgs.nixlore.dev>
References: <446127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446127#issuecomment-3341892186
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 446127`
Commit: [`d4775bb8c408f2716c606861a41a6bca8e9371ad`](https://github.com/NixOS/nixpkgs/commit/d4775bb8c408f2716c606861a41a6bca8e9371ad) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d4775bb8c408f2716c606861a41a6bca8e9371ad..pull/446127/head))
Merge: [`58fbdcddaa771f62dc442f6e864f6736442bd4d9`](https://github.com/NixOS/nixpkgs/commit/58fbdcddaa771f62dc442f6e864f6736442bd4d9)

Logs: https://github.com/qweered/nixpkgs-review-gha/actions/runs/18061988481

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- _2048-qt

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- _2048-qt

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- _2048-qt

---

Error logs: `x86_64-darwin`

_2048-qt
<pre>Running phase: qmakePrePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;qmakePrePhase&quot; }
Running phase: qtPreHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;qtPreHook&quot; }
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/64az50wv8lfbxamr702dvpfxix7565sh-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
QMAKEPATH=/nix/store/kj89nrx9j06hvjp2p6fqxl1rbd6xa5f2-qtbase-5.15.17-dev
qmake CONFIG+=nostrip CONFIG+=release PREFIX=/nix/store/ki9nxbcg5j6wsm2xpqkb425pn6dvc4sc-2048-qt-0.1.6 NIX_OUTPUT_OUT=/nix/store/ki9nxbcg5j6wsm2xpqkb425pn6dvc4sc-2048-qt-0.1.6 NIX_OUTPUT_DEV=/nix/store/ki9nxbcg5j6wsm2xpqkb425pn6dvc4sc-2048-qt-0.1.6 NIX_OUTPUT_BIN=/nix/store/ki9nxbcg5j6wsm2xpqkb425pn6dvc4sc-2048-qt-0.1.6 NIX_OUTPUT_DOC=/nix/store/ki9nxbcg5j6wsm2xpqkb425pn6dvc4sc-2048-qt-0.1.6/share/doc/qt-5.15.17 NIX_OUTPUT_QML=/nix/store/ki9nxbcg5j6wsm2xpqkb425pn6dvc4sc-2048-qt-0.1.6/lib/qt-5.15.17/qml NIX_OUTPUT_PLUGIN=/nix/store/ki9nxbcg5j6wsm2xpqkb425pn6dvc4sc-2048-qt-0.1.6/lib/qt-5.15.17/plugins
Info: creating stash file /nix/build/nix-32791-1102768808/source/.qmake.stash
Project ERROR: Unknown module(s) in QT: qml quick</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- _2048-qt

---

Error logs: `aarch64-darwin`

_2048-qt
<pre>Running phase: qmakePrePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;qmakePrePhase&quot; }
Running phase: qtPreHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;qtPreHook&quot; }
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/64az50wv8lfbxamr702dvpfxix7565sh-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
QMAKEPATH=/nix/store/19bzxd0i7g2vid58jfmwlnlbb598v224-qtbase-5.15.17-dev
qmake CONFIG+=nostrip CONFIG+=release PREFIX=/nix/store/zvnsh8j4a19j3wj9bn47canm0624y8p9-2048-qt-0.1.6 NIX_OUTPUT_OUT=/nix/store/zvnsh8j4a19j3wj9bn47canm0624y8p9-2048-qt-0.1.6 NIX_OUTPUT_DEV=/nix/store/zvnsh8j4a19j3wj9bn47canm0624y8p9-2048-qt-0.1.6 NIX_OUTPUT_BIN=/nix/store/zvnsh8j4a19j3wj9bn47canm0624y8p9-2048-qt-0.1.6 NIX_OUTPUT_DOC=/nix/store/zvnsh8j4a19j3wj9bn47canm0624y8p9-2048-qt-0.1.6/share/doc/qt-5.15.17 NIX_OUTPUT_QML=/nix/store/zvnsh8j4a19j3wj9bn47canm0624y8p9-2048-qt-0.1.6/lib/qt-5.15.17/qml NIX_OUTPUT_PLUGIN=/nix/store/zvnsh8j4a19j3wj9bn47canm0624y8p9-2048-qt-0.1.6/lib/qt-5.15.17/plugins
Info: creating stash file /nix/build/nix-90010-2805676245/source/.qmake.stash
Project ERROR: Unknown module(s) in QT: qml quick</pre>
