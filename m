From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] adms: fix build with c23
Date: Sat, 27 Dec 2025 16:07:31 +0000
Message-ID: <474585.c3694065554@nixpkgs.nixlore.dev>
In-Reply-To: <474585@nixpkgs.nixlore.dev>
References: <474585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474585#issuecomment-3694065554
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 474585`
Commit: [`d3daad7615e8941ff585173c99259afd856d342b`](https://github.com/NixOS/nixpkgs/commit/d3daad7615e8941ff585173c99259afd856d342b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d3daad7615e8941ff585173c99259afd856d342b..pull/474585/head))
Merge: [`f6cce1cf67bfce7ce9f27ea0490568d6dba73a6e`](https://github.com/NixOS/nixpkgs/commit/f6cce1cf67bfce7ce9f27ea0490568d6dba73a6e)

Logs: https://github.com/Moraxyc/nixpkgs-review-gha/actions/runs/20541126410

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- adms
- qucs-s

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- adms
- qucs-s

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- qucs-s

  :white_check_mark: 1 package built:

- adms

---

Error logs: `x86_64-darwin`

qucs-s
<pre>make[2]: *** [translations/CMakeFiles/translations.dir/build.make:161: translations/qucs_sv.qm] Segmentation fault: 11
make[1]: *** [CMakeFiles/Makefile2:1974: translations/CMakeFiles/translations.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 15%] Building CXX object qucs-s-spar-viewer/CMakeFiles/qucs-sspar-viewer.dir/codeeditor.cpp.o
[ 15%] Building CXX object qucs-s-spar-viewer/CMakeFiles/qucs-sspar-viewer.dir/smithchartwidget.cpp.o
[ 15%] Built target magnetics_autogen
[ 15%] Building CXX object qucs-s-spar-viewer/CMakeFiles/qucs-sspar-viewer.dir/rectangularplotwidget.cpp.o
[ 16%] Building CXX object qucs-s-spar-viewer/CMakeFiles/qucs-sspar-viewer.dir/polarplotwidget.cpp.o
[ 16%] Building CXX object qucs-s-spar-viewer/CMakeFiles/qucs-sspar-viewer.dir/matrixcombopopup.cpp.o
[ 16%] Building CXX object qucs-s-spar-viewer/CMakeFiles/qucs-sspar-viewer.dir/moc_qucs-s-spar-viewer.cpp.o
[ 16%] Building CXX object qucs-s-spar-viewer/CMakeFiles/qucs-sspar-viewer.dir/moc_codeeditor.cpp.o
[ 16%] Building CXX object qucs-s-spar-viewer/CMakeFiles/qucs-sspar-viewer.dir/moc_smithchartwidget.cpp.o
[ 16%] Building CXX object qucs-s-spar-viewer/CMakeFiles/qucs-sspar-viewer.dir/moc_rectangularplotwidget.cpp.o
[ 17%] Building CXX object qucs-s-spar-viewer/CMakeFiles/qucs-sspar-viewer.dir/moc_polarplotwidget.cpp.o
[ 17%] Building CXX object qucs-s-spar-viewer/CMakeFiles/qucs-sspar-viewer.dir/moc_matrixcombopopup.cpp.o
[ 17%] Building CXX object qucs-s-spar-viewer/CMakeFiles/qucs-sspar-viewer.dir/qrc_qucs-s-spar-viewer.cpp.o
Copying OS X content qucs-s-spar-viewer/qucs-sspar-viewer.app/Contents/Resources/qucs-s-spar-viewer.icns
[ 17%] Linking CXX executable qucs-sspar-viewer.app/Contents/MacOS/qucs-sspar-viewer
[ 17%] Built target qucs-sspar-viewer
make: *** [Makefile:146: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- adms
- qucs-s
