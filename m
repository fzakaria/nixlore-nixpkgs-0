From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libvgm: 0-unstable-2025-08-31 -> 0-unstable-2025-11-28
Date: Wed, 03 Dec 2025 18:42:58 +0000
Message-ID: <461981.c3608294783@nixpkgs.nixlore.dev>
In-Reply-To: <461981@nixpkgs.nixlore.dev>
References: <461981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461981#issuecomment-3608294783
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 461981`
Commit: `9a75336ac3181e4311e9c7cf8dc6e7c020273596`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- fooyin

  :white_check_mark: 6 packages built:

- fmtoy
- libvgm
- libvgm.dev
- mmlgui
- nixpkgs-manual
- vgmplay-libvgm

---

Error logs: `x86_64-linux`

fooyin
<pre>      |                                  ~~~~~~~~~~~~~~~~
  105 |                                  .arg(mode == EditMode::Editable ? 1 : 0)
      |                                  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  106 |                                  .arg(rect.width())
      |                                  ~~~~~~~~~~~~~~~~~~
  107 |                                  .arg(alignment);
      |                                  ~~~~^~~~~~~~~~~
/nix/store/zp6r9bxds1hldvkx1vbrk0d1ady17zhh-qtbase-6.10.1/include/QtCore/qstring.h:364:5: error: no type named ‘type’ in ‘struct std::enable_if&lt;false, QString&gt;’
  364 |     arg(Args &amp;&amp;...args) const
      |     ^~~
[ 12%] Building CXX object src/utils/CMakeFiles/fooyin_utils.dir/database/dbconnection.cpp.o
[ 13%] Building CXX object src/utils/CMakeFiles/fooyin_utils.dir/database/dbconnectionhandler.cpp.o
[ 13%] Building CXX object src/utils/CMakeFiles/fooyin_utils.dir/database/dbconnectionpool.cpp.o
[ 13%] Building CXX object src/utils/CMakeFiles/fooyin_utils.dir/database/dbconnectionprovider.cpp.o
[ 13%] Building CXX object src/utils/CMakeFiles/fooyin_utils.dir/database/dbquery.cpp.o
make[2]: *** [src/utils/CMakeFiles/fooyin_utils.dir/build.make:253: src/utils/CMakeFiles/fooyin_utils.dir/starrating.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
[ 13%] Building CXX object src/utils/CMakeFiles/fooyin_utils.dir/database/dbtransaction.cpp.o
make[1]: *** [CMakeFiles/Makefile2:1135: src/utils/CMakeFiles/fooyin_utils.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

---

`fooyin` is already borked on master, so disregarding that: #467288
