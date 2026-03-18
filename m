From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbass{,_fx,midi,mix}: support darwin; add ulysseszhan to maintainers
Date: Wed, 18 Mar 2026 20:23:17 +0000
Message-ID: <501122.c4085359196@nixpkgs.nixlore.dev>
In-Reply-To: <501122@nixpkgs.nixlore.dev>
References: <501122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501122#issuecomment-4085359196
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#501122](https://github.com/NixOS/nixpkgs/pull/501122)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 501122`
Commit: [`efaddd838a138cb22982a589d3d278731aa1fd10`](https://github.com/NixOS/nixpkgs/commit/efaddd838a138cb22982a589d3d278731aa1fd10) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/efaddd838a138cb22982a589d3d278731aa1fd10..pull/501122/head))
Merge: [`d644e6f9e9ac208c9038db4f90cbbf3ffd8ded91`](https://github.com/NixOS/nixpkgs/commit/d644e6f9e9ac208c9038db4f90cbbf3ffd8ded91)

Logs: https://github.com/UlyssesZh/nixpkgs-review-gha/actions/runs/23264470115

---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- ultrastar-creator
- ultrastar-manager
- vgmtrans

  :white_check_mark: 4 packages built:

- libbass
- libbass_fx
- libbassmidi
- libbassmix

---

Error logs: `x86_64-darwin`

ultrastar-creator
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;qtPreHook&quot; }
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/kv58pw863sisb2h4whwn4m8msla77si1-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
QMAKEPATH=/nix/store/8gam2zdwlk17f8c2cas9m9frv9n9hf35-qtbase-5.15.18-dev
qmake CONFIG+=nostrip CONFIG+=release PREFIX=/nix/store/8p6mykqx360khfzfmigvg3mcwnpdmvr7-ultrastar-creator-2019-04-23 NIX_OUTPUT_OUT=/nix/store/8p6mykqx360khfzfmigvg3mcwnpdmvr7-ultrastar-creator-2019-04-23 NIX_OUTPUT_DEV=/nix/store/8p6mykqx360khfzfmigvg3mcwnpdmvr7-ultrastar-creator-2019-04-23 NIX_OUTPUT_BIN=/nix/store/8p6mykqx360khfzfmigvg3mcwnpdmvr7-ultrastar-creator-2019-04-23 NIX_OUTPUT_DOC=/nix/store/8p6mykqx360khfzfmigvg3mcwnpdmvr7-ultrastar-creator-2019-04-23/share/doc/qt-5.15.18 NIX_OUTPUT_QML=/nix/store/8p6mykqx360khfzfmigvg3mcwnpdmvr7-ultrastar-creator-2019-04-23/lib/qt-5.15.18/qml NIX_OUTPUT_PLUGIN=/nix/store/8p6mykqx360khfzfmigvg3mcwnpdmvr7-ultrastar-creator-2019-04-23/lib/qt-5.15.18/plugins
Info: creating stash file /nix/build/nix-4029-1858444679/source/src/.qmake.stash
qmake: enabled parallel building
qmake: enabled parallel installing
configurePhase completed in 34 seconds
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j3 SHELL=/nix/store/ymlpj1ajg53a2rblavf8zbaiwwaliv84-bash-5.3p9/bin/bash
make: *** No rule to make target &#x27;../lib/macx/libbass.dylib&#x27;, needed by &#x27;../../../../store/8p6mykqx360khfzfmigvg3mcwnpdmvr7-ultrastar-creator-2019-04-23/bin/UltraStar-Creator.app/Contents/Frameworks/libbass.dylib&#x27;.  Stop.
make: *** Waiting for unfinished jobs....</pre>

ultrastar-manager
<pre>Running phase: qtPreHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;qtPreHook&quot; }
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/kqc4y2cawm21ziaqir1ramjdaf8rmam8-source-patched
source root is source-patched
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Info: creating stash file /nix/build/nix-4029-1858444690/source-patched/src/.qmake.stash
make: *** No rule to make target &#x27;../bin/release/plugins&#x27;, needed by &#x27;../../../../store/bghqzq9sjmd3rlzmih8smay009vh0qwc-ultrastar-manager-2019-04-23/bin/UltraStar-Manager.app/Contents/MacOS/plugins&#x27;.  Stop.</pre>

vgmtrans
<pre>[276/279] Building CXX object src/ui/qt/CMakeFiles/vgmtrans.dir/qrc_resources.cpp.o
[277/279] Building CXX object src/ui/qt/CMakeFiles/vgmtrans.dir/workarea/VGMFileView.cpp.o
[278/279] Building CXX object src/ui/qt/CMakeFiles/vgmtrans.dir/workarea/VGMFileListView.cpp.o
[279/279] Linking CXX executable bin/VGMTrans.app/Contents/MacOS/VGMTrans
buildPhase completed in 9 minutes 17 seconds
Running phase: glibPreInstallPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;glibPreInstallPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
install flags: -j3 install
[0/1] Install the project...
-- Install configuration: &quot;Release&quot;
Running phase: qtOwnPathsHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;qtOwnPathsHook&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
wrapping Qt applications in /nix/store/l263bgib2rvb0xcpicpdakl9ixpzxvdq-vgmtrans-1.2/bin /nix/store/l263bgib2rvb0xcpicpdakl9ixpzxvdq-vgmtrans-1.2/sbin /nix/store/l263bgib2rvb0xcpicpdakl9ixpzxvdq-vgmtrans-1.2/libexec /nix/store/l263bgib2rvb0xcpicpdakl9ixpzxvdq-vgmtrans-1.2/Applications
find: &#x27;/nix/store/l263bgib2rvb0xcpicpdakl9ixpzxvdq-vgmtrans-1.2&#x27;: No such file or directory
Running phase: postPatchMkspecs
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;postPatchMkspecs&quot; }</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- ultrastar-creator
- ultrastar-manager
- vgmtrans

  :white_check_mark: 4 packages built:

- libbass
- libbass_fx
- libbassmidi
- libbassmix

---

Error logs: `aarch64-darwin`

ultrastar-creator
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/kv58pw863sisb2h4whwn4m8msla77si1-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
QMAKEPATH=/nix/store/vcsjdcbpxcas30zmxrlqcz7qrmxfy2d8-qtbase-5.15.18-dev
qmake CONFIG+=nostrip CONFIG+=release PREFIX=/nix/store/8gk4bq4krc7833pgcnp6jf96gaxq2iyj-ultrastar-creator-2019-04-23 NIX_OUTPUT_OUT=/nix/store/8gk4bq4krc7833pgcnp6jf96gaxq2iyj-ultrastar-creator-2019-04-23 NIX_OUTPUT_DEV=/nix/store/8gk4bq4krc7833pgcnp6jf96gaxq2iyj-ultrastar-creator-2019-04-23 NIX_OUTPUT_BIN=/nix/store/8gk4bq4krc7833pgcnp6jf96gaxq2iyj-ultrastar-creator-2019-04-23 NIX_OUTPUT_DOC=/nix/store/8gk4bq4krc7833pgcnp6jf96gaxq2iyj-ultrastar-creator-2019-04-23/share/doc/qt-5.15.18 NIX_OUTPUT_QML=/nix/store/8gk4bq4krc7833pgcnp6jf96gaxq2iyj-ultrastar-creator-2019-04-23/lib/qt-5.15.18/qml NIX_OUTPUT_PLUGIN=/nix/store/8gk4bq4krc7833pgcnp6jf96gaxq2iyj-ultrastar-creator-2019-04-23/lib/qt-5.15.18/plugins
Info: creating stash file /nix/build/nix-4035-3444867327/source/src/.qmake.stash
qmake: enabled parallel building
qmake: enabled parallel installing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j3 SHELL=/nix/store/3zrx6av2d1141igkcn8477cvbfqpcmcf-bash-5.3p9/bin/bash
make: *** No rule to make target &#x27;../lib/macx/libbass.dylib&#x27;, needed by &#x27;../../../../store/8gk4bq4krc7833pgcnp6jf96gaxq2iyj-ultrastar-creator-2019-04-23/bin/UltraStar-Creator.app/Contents/Frameworks/libbass.dylib&#x27;.  Stop.
make: *** Waiting for unfinished jobs....</pre>

ultrastar-manager
<pre>Running phase: qtPreHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;qtPreHook&quot; }
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/pprs6ni0gjykf1gw0px71jnkk43dx1bl-source-patched
source root is source-patched
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Info: creating stash file /nix/build/nix-4035-3444867339/source-patched/src/.qmake.stash
make: *** No rule to make target &#x27;../bin/release/plugins&#x27;, needed by &#x27;../../../../store/gmlqpy2np5w8vibf95w92irlnwm2jfab-ultrastar-manager-2019-04-23/bin/UltraStar-Manager.app/Contents/MacOS/plugins&#x27;.  Stop.</pre>

vgmtrans
<pre>[266/269] Building CXX object src/ui/qt/CMakeFiles/vgmtrans.dir/qrc_resources.cpp.o
[267/269] Building CXX object src/ui/qt/CMakeFiles/vgmtrans.dir/workarea/VGMFileView.cpp.o
[268/269] Building CXX object src/ui/qt/CMakeFiles/vgmtrans.dir/workarea/VGMFileListView.cpp.o
[269/269] Linking CXX executable bin/VGMTrans.app/Contents/MacOS/VGMTrans
buildPhase completed in 4 minutes 44 seconds
Running phase: glibPreInstallPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;glibPreInstallPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
install flags: -j3 install
[0/1] Install the project...
-- Install configuration: &quot;Release&quot;
Running phase: qtOwnPathsHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;qtOwnPathsHook&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
wrapping Qt applications in /nix/store/pk4xckslmgj9kx9g952jwm5268sxxi00-vgmtrans-1.2/bin /nix/store/pk4xckslmgj9kx9g952jwm5268sxxi00-vgmtrans-1.2/sbin /nix/store/pk4xckslmgj9kx9g952jwm5268sxxi00-vgmtrans-1.2/libexec /nix/store/pk4xckslmgj9kx9g952jwm5268sxxi00-vgmtrans-1.2/Applications
find: &#x27;/nix/store/pk4xckslmgj9kx9g952jwm5268sxxi00-vgmtrans-1.2&#x27;: No such file or directory
Running phase: postPatchMkspecs
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;postPatchMkspecs&quot; }</pre>
