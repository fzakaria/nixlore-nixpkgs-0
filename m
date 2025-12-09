From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] asmjit: 0-unstable-2025-02-12 -> 1.18-unstable-2025-11-03 ; blend2d: 0.12 -> 0.21.2-unstable-2025-11-03; pdf4qt: 1.5.1.0 -> 1.5.2.0
Date: Tue, 09 Dec 2025 12:56:20 +0000
Message-ID: <469196.c3632133486@nixpkgs.nixlore.dev>
In-Reply-To: <469196@nixpkgs.nixlore.dev>
References: <469196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469196#issuecomment-3632133486
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#469196](https://github.com/NixOS/nixpkgs/pull/469196)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 469196`
Commit: [`e09f71a9333b5f9b5cb97c1bf724fc3638e353ff`](https://github.com/NixOS/nixpkgs/commit/e09f71a9333b5f9b5cb97c1bf724fc3638e353ff) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e09f71a9333b5f9b5cb97c1bf724fc3638e353ff..pull/469196/head))
Merge: [`477a47ddcc0fbcb22deaade3558a91bf74aed9e8`](https://github.com/NixOS/nixpkgs/commit/477a47ddcc0fbcb22deaade3558a91bf74aed9e8)

Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/20062938445

---
### `x86_64-linux`

  :x: 1 package failed to build:

- pdf4qt

  :white_check_mark: 4 packages built:

- asmjit
- blend2d
- blend2d.dev
- rpcs3

---

Error logs: `x86_64-linux`

pdf4qt
<pre>      |             ~~~~~~^~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/zp6r9bxds1hldvkx1vbrk0d1ady17zhh-qtbase-6.10.1/include/QtCore/QFile:1,
                 from /build/source/Pdf4QtLibCore/sources/pdffont.cpp:37:
/nix/store/zp6r9bxds1hldvkx1vbrk0d1ady17zhh-qtbase-6.10.1/include/QtCore/qfile.h:291:32: note: declared here
  291 |     QFILE_MAYBE_NODISCARD bool open(OpenMode flags) override;
      |                                ^~~~
[ 24%] Building CXX object Pdf4QtLibCore/CMakeFiles/Pdf4QtLibCore.dir/sources/pdfimageconversion.cpp.o
[ 24%] Building CXX object Pdf4QtLibCore/CMakeFiles/Pdf4QtLibCore.dir/sources/pdfcolorconvertor.cpp.o
[ 25%] Building CXX object Pdf4QtLibCore/CMakeFiles/Pdf4QtLibCore.dir/sources/pdftextlayoutgenerator.cpp.o
[ 25%] Building CXX object Pdf4QtLibCore/CMakeFiles/Pdf4QtLibCore.dir/sources/pdfwidgetsnapshot.cpp.o
[ 25%] Building CXX object Pdf4QtLibCore/CMakeFiles/Pdf4QtLibCore.dir/sources/pdfcertificatestore.cpp.o
[ 26%] Building CXX object Pdf4QtLibCore/CMakeFiles/Pdf4QtLibCore.dir/sources/pdfblpainter.cpp.o
/build/source/Pdf4QtLibCore/sources/pdfblpainter.cpp:35:10: fatal error: blend2d.h: No such file or directory
   35 | #include &lt;blend2d.h&gt;
      |          ^~~~~~~~~~~
compilation terminated.
make[2]: *** [Pdf4QtLibCore/CMakeFiles/Pdf4QtLibCore.dir/build.make:1205: Pdf4QtLibCore/CMakeFiles/Pdf4QtLibCore.dir/sources/pdfblpainter.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:950: Pdf4QtLibCore/CMakeFiles/Pdf4QtLibCore.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- pdf4qt

  :white_check_mark: 4 packages built:

- asmjit
- blend2d
- blend2d.dev
- rpcs3

---

Error logs: `aarch64-linux`

pdf4qt
<pre>In file included from /nix/store/sy1p2xzc9kd74vbap07c6axkw95am19f-qtbase-6.10.1/include/QtCore/QFile:1,
                 from /build/source/Pdf4QtLibCore/sources/pdffont.cpp:37:
/nix/store/sy1p2xzc9kd74vbap07c6axkw95am19f-qtbase-6.10.1/include/QtCore/qfile.h:291:32: note: declared here
  291 |     QFILE_MAYBE_NODISCARD bool open(OpenMode flags) override;
      |                                ^~~~
[ 24%] Building CXX object Pdf4QtLibCore/CMakeFiles/Pdf4QtLibCore.dir/sources/pdfimageconversion.cpp.o
[ 24%] Building CXX object Pdf4QtLibCore/CMakeFiles/Pdf4QtLibCore.dir/sources/pdfcolorconvertor.cpp.o
[ 25%] Building CXX object Pdf4QtLibCore/CMakeFiles/Pdf4QtLibCore.dir/sources/pdftextlayoutgenerator.cpp.o
[ 25%] Building CXX object Pdf4QtLibCore/CMakeFiles/Pdf4QtLibCore.dir/sources/pdfwidgetsnapshot.cpp.o
[ 25%] Building CXX object Pdf4QtLibCore/CMakeFiles/Pdf4QtLibCore.dir/sources/pdfcertificatestore.cpp.o
[ 26%] Building CXX object Pdf4QtLibCore/CMakeFiles/Pdf4QtLibCore.dir/sources/pdfblpainter.cpp.o
[ 26%] Building CXX object Pdf4QtLibCore/CMakeFiles/Pdf4QtLibCore.dir/sources/pdfpagecontenteditorprocessor.cpp.o
/build/source/Pdf4QtLibCore/sources/pdfblpainter.cpp:35:10: fatal error: blend2d.h: No such file or directory
   35 | #include &lt;blend2d.h&gt;
      |          ^~~~~~~~~~~
compilation terminated.
make[2]: *** [Pdf4QtLibCore/CMakeFiles/Pdf4QtLibCore.dir/build.make:1205: Pdf4QtLibCore/CMakeFiles/Pdf4QtLibCore.dir/sources/pdfblpainter.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:950: Pdf4QtLibCore/CMakeFiles/Pdf4QtLibCore.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- asmjit
- blend2d
- blend2d.dev

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- asmjit
- blend2d
- blend2d.dev
