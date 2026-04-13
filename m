From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qt6Packages.pyotherside: init at 1.6.2
Date: Mon, 13 Apr 2026 13:53:28 +0000
Message-ID: <504125.c4236902288@nixpkgs.nixlore.dev>
In-Reply-To: <504125@nixpkgs.nixlore.dev>
References: <504125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504125#issuecomment-4236902288
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504125`
Commit: [`228dd970d6a7662d1cb5bec7aa1925760c8f4ba4`](https://github.com/NixOS/nixpkgs/commit/228dd970d6a7662d1cb5bec7aa1925760c8f4ba4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/228dd970d6a7662d1cb5bec7aa1925760c8f4ba4..pull/504125/head))
Merge: [`7eeb942cee64b766ba58a4eb96c7bd5b96d408cc`](https://github.com/NixOS/nixpkgs/commit/7eeb942cee64b766ba58a4eb96c7bd5b96d408cc)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/24346798850

---
### `x86_64-linux`

  :x: 1 package failed to build:

- pure-maps

  :white_check_mark: 2 packages built:

- kdePackages.pyotherside (qt6Packages.pyotherside)
- libsForQt5.pyotherside (plasma5Packages.pyotherside)

---
### `aarch64-linux`

  :x: 1 package failed to build:

- pure-maps

  :white_check_mark: 2 packages built:

- kdePackages.pyotherside (qt6Packages.pyotherside)
- libsForQt5.pyotherside (plasma5Packages.pyotherside)

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- kdePackages.pyotherside (qt6Packages.pyotherside)
- libsForQt5.pyotherside (plasma5Packages.pyotherside)

---

Error logs: `x86_64-darwin`

kdePackages.pyotherside
<pre>Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
install flags: -j3 SHELL=/nix/store/66x1d7x3x043rkcrrrd5602aay0g6xsn-bash-5.3p9/bin/bash gsettingsschemadir=/nix/store/7y5715lksn4prmwcps48wr3s10qa4nk3-pyotherside-1.6.2/share/gsettings-schemas/pyotherside-1.6.2/glib-2.0/schemas/ gsettingsschemadir=/nix/store/7y5715lksn4prmwcps48wr3s10qa4nk3-pyotherside-1.6.2/share/gsettings-schemas/pyotherside-1.6.2/glib-2.0/schemas/ sub-src-install_subtargets
cd src/ &amp;&amp; ( test -e Makefile || /nix/store/9hbvmhvghxxr6m65842azm0i478gz5cy-qtbase-6.10.2/bin/qmake -o Makefile /nix/build/nix-5016-519311699/source/src/src.pro PREFIX=/nix/store/7y5715lksn4prmwcps48wr3s10qa4nk3-pyotherside-1.6.2 NIX_OUTPUT_OUT=/nix/store/7y5715lksn4prmwcps48wr3s10qa4nk3-pyotherside-1.6.2 NIX_OUTPUT_DEV=/nix/store/7y5715lksn4prmwcps48wr3s10qa4nk3-pyotherside-1.6.2 NIX_OUTPUT_BIN=/nix/store/7y5715lksn4prmwcps48wr3s10qa4nk3-pyotherside-1.6.2 NIX_OUTPUT_QML=/nix/store/7y5715lksn4prmwcps48wr3s10qa4nk3-pyotherside-1.6.2/lib/qt-6/qml NIX_OUTPUT_PLUGIN=/nix/store/7y5715lksn4prmwcps48wr3s10qa4nk3-pyotherside-1.6.2/lib/qt-6/plugins ) &amp;&amp; make -f Makefile install
make[1]: Entering directory &#x27;/nix/build/nix-5016-519311699/source/src&#x27;
/nix/store/9hbvmhvghxxr6m65842azm0i478gz5cy-qtbase-6.10.2/bin/qmake -install qinstall -exe libpyothersideplugin.dylib /nix/store/7y5715lksn4prmwcps48wr3s10qa4nk3-pyotherside-1.6.2/lib/qt-6/qml/io/thp/pyotherside/libpyothersideplugin.dylib
/nix/store/9hbvmhvghxxr6m65842azm0i478gz5cy-qtbase-6.10.2/bin/qmake -install qinstall /nix/build/nix-5016-519311699/source/src/qmldir /nix/store/7y5715lksn4prmwcps48wr3s10qa4nk3-pyotherside-1.6.2/lib/qt-6/qml/io/thp/pyotherside/qmldir
strip -S -x /nix/store/7y5715lksn4prmwcps48wr3s10qa4nk3-pyotherside-1.6.2/lib/qt-6/qml/io/thp/pyotherside/libpyothersideplugin.dylib
/nix/store/9hbvmhvghxxr6m65842azm0i478gz5cy-qtbase-6.10.2/bin/qmake -install qinstall /nix/build/nix-5016-519311699/source/src/pyotherside.qmltypes /nix/store/7y5715lksn4prmwcps48wr3s10qa4nk3-pyotherside-1.6.2/lib/qt-6/qml/io/thp/pyotherside/pyotherside.qmltypes
make[1]: Leaving directory &#x27;/nix/build/nix-5016-519311699/source/src&#x27;
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/build/nix-5016-519311699/ in /nix/store/7y5715lksn4prmwcps48wr3s10qa4nk3-pyotherside-1.6.2...
patching script interpreter paths in /nix/store/7y5715lksn4prmwcps48wr3s10qa4nk3-pyotherside-1.6.2
stripping (with command strip and flags -S) in  /nix/store/7y5715lksn4prmwcps48wr3s10qa4nk3-pyotherside-1.6.2/lib
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
/nix/build/nix-5016-519311699/source/qtquicktests /nix/build/nix-5016-519311699/source
./run: line 3: /nix/build/nix-5016-519311699/source/qtquicktests/qtquicktests: No such file or directory
./run: line 3: exec: /nix/build/nix-5016-519311699/source/qtquicktests/qtquicktests: cannot execute: No such file or directory</pre>

libsForQt5.pyotherside
<pre>********* Finished testing of TestPyOtherSide *********
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
install flags: -j3 SHELL=/nix/store/66x1d7x3x043rkcrrrd5602aay0g6xsn-bash-5.3p9/bin/bash sub-src-install_subtargets
cd src/ &amp;&amp; ( test -e Makefile || /nix/store/h1kwd79fz0sza8sczi2gpm003vwyd9fx-qtbase-5.15.18-dev/bin/qmake -o Makefile /nix/build/nix-5016-519311698/source/src/src.pro CONFIG+=nostrip CONFIG+=release PREFIX=/nix/store/b9mwb0g1p8k422axy1fqddsbg0has7g3-pyotherside-1.6.2 NIX_OUTPUT_OUT=/nix/store/b9mwb0g1p8k422axy1fqddsbg0has7g3-pyotherside-1.6.2 NIX_OUTPUT_DEV=/nix/store/b9mwb0g1p8k422axy1fqddsbg0has7g3-pyotherside-1.6.2 NIX_OUTPUT_BIN=/nix/store/b9mwb0g1p8k422axy1fqddsbg0has7g3-pyotherside-1.6.2 NIX_OUTPUT_DOC=/nix/store/b9mwb0g1p8k422axy1fqddsbg0has7g3-pyotherside-1.6.2/share/doc/qt-5.15.18 NIX_OUTPUT_QML=/nix/store/b9mwb0g1p8k422axy1fqddsbg0has7g3-pyotherside-1.6.2/lib/qt-5.15.18/qml NIX_OUTPUT_PLUGIN=/nix/store/b9mwb0g1p8k422axy1fqddsbg0has7g3-pyotherside-1.6.2/lib/qt-5.15.18/plugins ) &amp;&amp; make -f Makefile install
make[1]: Entering directory &#x27;/nix/build/nix-5016-519311698/source/src&#x27;
/nix/store/h1kwd79fz0sza8sczi2gpm003vwyd9fx-qtbase-5.15.18-dev/bin/qmake -install qinstall /nix/build/nix-5016-519311698/source/src/qmldir /nix/store/b9mwb0g1p8k422axy1fqddsbg0has7g3-pyotherside-1.6.2/lib/qt-5.15.18/qml/io/thp/pyotherside/qmldir
/nix/store/h1kwd79fz0sza8sczi2gpm003vwyd9fx-qtbase-5.15.18-dev/bin/qmake -install qinstall -exe libpyothersideplugin.dylib /nix/store/b9mwb0g1p8k422axy1fqddsbg0has7g3-pyotherside-1.6.2/lib/qt-5.15.18/qml/io/thp/pyotherside/libpyothersideplugin.dylib
/nix/store/h1kwd79fz0sza8sczi2gpm003vwyd9fx-qtbase-5.15.18-dev/bin/qmake -install qinstall /nix/build/nix-5016-519311698/source/src/pyotherside.qmltypes /nix/store/b9mwb0g1p8k422axy1fqddsbg0has7g3-pyotherside-1.6.2/lib/qt-5.15.18/qml/io/thp/pyotherside/pyotherside.qmltypes
make[1]: Leaving directory &#x27;/nix/build/nix-5016-519311698/source/src&#x27;
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/build/nix-5016-519311698/ in /nix/store/b9mwb0g1p8k422axy1fqddsbg0has7g3-pyotherside-1.6.2...
patching script interpreter paths in /nix/store/b9mwb0g1p8k422axy1fqddsbg0has7g3-pyotherside-1.6.2
stripping (with command strip and flags -S) in  /nix/store/b9mwb0g1p8k422axy1fqddsbg0has7g3-pyotherside-1.6.2/lib
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
/nix/build/nix-5016-519311698/source/qtquicktests /nix/build/nix-5016-519311698/source
./run: line 3: /nix/build/nix-5016-519311698/source/qtquicktests/qtquicktests: No such file or directory
./run: line 3: exec: /nix/build/nix-5016-519311698/source/qtquicktests/qtquicktests: cannot execute: No such file or directory</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- kdePackages.pyotherside (qt6Packages.pyotherside)
- libsForQt5.pyotherside (plasma5Packages.pyotherside)

---

Error logs: `aarch64-darwin`

kdePackages.pyotherside
<pre>Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
install flags: -j3 SHELL=/nix/store/s0psayl7zvkvwdcqc8fy1sbv8rlf1yq8-bash-5.3p9/bin/bash gsettingsschemadir=/nix/store/2k3rqskl916p7q1600mrpgyw80gq1ysk-pyotherside-1.6.2/share/gsettings-schemas/pyotherside-1.6.2/glib-2.0/schemas/ gsettingsschemadir=/nix/store/2k3rqskl916p7q1600mrpgyw80gq1ysk-pyotherside-1.6.2/share/gsettings-schemas/pyotherside-1.6.2/glib-2.0/schemas/ sub-src-install_subtargets
cd src/ &amp;&amp; ( test -e Makefile || /nix/store/wjardn0gln6bm81nj5rvqbh62iwg2ybb-qtbase-6.10.2/bin/qmake -o Makefile /nix/build/nix-15070-3395644222/source/src/src.pro PREFIX=/nix/store/2k3rqskl916p7q1600mrpgyw80gq1ysk-pyotherside-1.6.2 NIX_OUTPUT_OUT=/nix/store/2k3rqskl916p7q1600mrpgyw80gq1ysk-pyotherside-1.6.2 NIX_OUTPUT_DEV=/nix/store/2k3rqskl916p7q1600mrpgyw80gq1ysk-pyotherside-1.6.2 NIX_OUTPUT_BIN=/nix/store/2k3rqskl916p7q1600mrpgyw80gq1ysk-pyotherside-1.6.2 NIX_OUTPUT_QML=/nix/store/2k3rqskl916p7q1600mrpgyw80gq1ysk-pyotherside-1.6.2/lib/qt-6/qml NIX_OUTPUT_PLUGIN=/nix/store/2k3rqskl916p7q1600mrpgyw80gq1ysk-pyotherside-1.6.2/lib/qt-6/plugins ) &amp;&amp; make -f Makefile install
make[1]: Entering directory &#x27;/nix/build/nix-15070-3395644222/source/src&#x27;
/nix/store/wjardn0gln6bm81nj5rvqbh62iwg2ybb-qtbase-6.10.2/bin/qmake -install qinstall -exe libpyothersideplugin.dylib /nix/store/2k3rqskl916p7q1600mrpgyw80gq1ysk-pyotherside-1.6.2/lib/qt-6/qml/io/thp/pyotherside/libpyothersideplugin.dylib
/nix/store/wjardn0gln6bm81nj5rvqbh62iwg2ybb-qtbase-6.10.2/bin/qmake -install qinstall /nix/build/nix-15070-3395644222/source/src/qmldir /nix/store/2k3rqskl916p7q1600mrpgyw80gq1ysk-pyotherside-1.6.2/lib/qt-6/qml/io/thp/pyotherside/qmldir
strip -S -x /nix/store/2k3rqskl916p7q1600mrpgyw80gq1ysk-pyotherside-1.6.2/lib/qt-6/qml/io/thp/pyotherside/libpyothersideplugin.dylib
/nix/store/wjardn0gln6bm81nj5rvqbh62iwg2ybb-qtbase-6.10.2/bin/qmake -install qinstall /nix/build/nix-15070-3395644222/source/src/pyotherside.qmltypes /nix/store/2k3rqskl916p7q1600mrpgyw80gq1ysk-pyotherside-1.6.2/lib/qt-6/qml/io/thp/pyotherside/pyotherside.qmltypes
make[1]: Leaving directory &#x27;/nix/build/nix-15070-3395644222/source/src&#x27;
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/build/nix-15070-3395644222/ in /nix/store/2k3rqskl916p7q1600mrpgyw80gq1ysk-pyotherside-1.6.2...
patching script interpreter paths in /nix/store/2k3rqskl916p7q1600mrpgyw80gq1ysk-pyotherside-1.6.2
stripping (with command strip and flags -S) in  /nix/store/2k3rqskl916p7q1600mrpgyw80gq1ysk-pyotherside-1.6.2/lib
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
/nix/build/nix-15070-3395644222/source/qtquicktests /nix/build/nix-15070-3395644222/source
./run: line 3: /nix/build/nix-15070-3395644222/source/qtquicktests/qtquicktests: No such file or directory
./run: line 3: exec: /nix/build/nix-15070-3395644222/source/qtquicktests/qtquicktests: cannot execute: No such file or directory</pre>

libsForQt5.pyotherside
<pre>********* Finished testing of TestPyOtherSide *********
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
install flags: -j3 SHELL=/nix/store/s0psayl7zvkvwdcqc8fy1sbv8rlf1yq8-bash-5.3p9/bin/bash sub-src-install_subtargets
cd src/ &amp;&amp; ( test -e Makefile || /nix/store/vlfbnjb258v6vdjarpm7b55zvcjfk6x9-qtbase-5.15.18-dev/bin/qmake -o Makefile /nix/build/nix-15070-3395644221/source/src/src.pro CONFIG+=nostrip CONFIG+=release PREFIX=/nix/store/0yj7lni0ywqagbk53x3dz1h84g90zp0s-pyotherside-1.6.2 NIX_OUTPUT_OUT=/nix/store/0yj7lni0ywqagbk53x3dz1h84g90zp0s-pyotherside-1.6.2 NIX_OUTPUT_DEV=/nix/store/0yj7lni0ywqagbk53x3dz1h84g90zp0s-pyotherside-1.6.2 NIX_OUTPUT_BIN=/nix/store/0yj7lni0ywqagbk53x3dz1h84g90zp0s-pyotherside-1.6.2 NIX_OUTPUT_DOC=/nix/store/0yj7lni0ywqagbk53x3dz1h84g90zp0s-pyotherside-1.6.2/share/doc/qt-5.15.18 NIX_OUTPUT_QML=/nix/store/0yj7lni0ywqagbk53x3dz1h84g90zp0s-pyotherside-1.6.2/lib/qt-5.15.18/qml NIX_OUTPUT_PLUGIN=/nix/store/0yj7lni0ywqagbk53x3dz1h84g90zp0s-pyotherside-1.6.2/lib/qt-5.15.18/plugins ) &amp;&amp; make -f Makefile install
make[1]: Entering directory &#x27;/nix/build/nix-15070-3395644221/source/src&#x27;
/nix/store/vlfbnjb258v6vdjarpm7b55zvcjfk6x9-qtbase-5.15.18-dev/bin/qmake -install qinstall -exe libpyothersideplugin.dylib /nix/store/0yj7lni0ywqagbk53x3dz1h84g90zp0s-pyotherside-1.6.2/lib/qt-5.15.18/qml/io/thp/pyotherside/libpyothersideplugin.dylib
/nix/store/vlfbnjb258v6vdjarpm7b55zvcjfk6x9-qtbase-5.15.18-dev/bin/qmake -install qinstall /nix/build/nix-15070-3395644221/source/src/qmldir /nix/store/0yj7lni0ywqagbk53x3dz1h84g90zp0s-pyotherside-1.6.2/lib/qt-5.15.18/qml/io/thp/pyotherside/qmldir
/nix/store/vlfbnjb258v6vdjarpm7b55zvcjfk6x9-qtbase-5.15.18-dev/bin/qmake -install qinstall /nix/build/nix-15070-3395644221/source/src/pyotherside.qmltypes /nix/store/0yj7lni0ywqagbk53x3dz1h84g90zp0s-pyotherside-1.6.2/lib/qt-5.15.18/qml/io/thp/pyotherside/pyotherside.qmltypes
make[1]: Leaving directory &#x27;/nix/build/nix-15070-3395644221/source/src&#x27;
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/build/nix-15070-3395644221/ in /nix/store/0yj7lni0ywqagbk53x3dz1h84g90zp0s-pyotherside-1.6.2...
patching script interpreter paths in /nix/store/0yj7lni0ywqagbk53x3dz1h84g90zp0s-pyotherside-1.6.2
stripping (with command strip and flags -S) in  /nix/store/0yj7lni0ywqagbk53x3dz1h84g90zp0s-pyotherside-1.6.2/lib
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
/nix/build/nix-15070-3395644221/source/qtquicktests /nix/build/nix-15070-3395644221/source
./run: line 3: /nix/build/nix-15070-3395644221/source/qtquicktests/qtquicktests: No such file or directory
./run: line 3: exec: /nix/build/nix-15070-3395644221/source/qtquicktests/qtquicktests: cannot execute: No such file or directory</pre>
