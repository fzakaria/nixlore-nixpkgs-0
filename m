From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nchat:_5.12.21_=E2=86=92_5.13.17?=
Date: Mon, 09 Mar 2026 11:46:38 +0000
Message-ID: <498193.c4023181468@nixpkgs.nixlore.dev>
In-Reply-To: <498193@nixpkgs.nixlore.dev>
References: <498193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498193#issuecomment-4023181468
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 498193`
Commit: [`2d08c006a69337b8bfab9db24381d06174465f02`](https://github.com/NixOS/nixpkgs/commit/2d08c006a69337b8bfab9db24381d06174465f02) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2d08c006a69337b8bfab9db24381d06174465f02..pull/498193/head))
Merge: [`b33662369e6dddbecd18a6e35b8c273779482731`](https://github.com/NixOS/nixpkgs/commit/b33662369e6dddbecd18a6e35b8c273779482731)

Logs: https://github.com/sikmir/nixpkgs-review-gha/actions/runs/22851082958

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nchat

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nchat

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- nchat

---

Error logs: `x86_64-darwin`

nchat
<pre>[ 62%] Building CXX object CMakeFiles/nchat.dir/src/uifilelistdialog.cpp.o
[ 65%] Building CXX object CMakeFiles/nchat.dir/src/uihelpview.cpp.o
[ 65%] Building CXX object CMakeFiles/nchat.dir/src/uihistoryview.cpp.o
[ 68%] Building CXX object CMakeFiles/nchat.dir/src/uikeyconfig.cpp.o
[ 68%] Building CXX object CMakeFiles/nchat.dir/src/uikeydump.cpp.o
[ 71%] Building CXX object CMakeFiles/nchat.dir/src/uikeyinput.cpp.o
[ 71%] Building CXX object CMakeFiles/nchat.dir/src/uilistborderview.cpp.o
[ 74%] Building CXX object CMakeFiles/nchat.dir/src/uilistdialog.cpp.o
[ 77%] Building CXX object CMakeFiles/nchat.dir/src/uilistview.cpp.o
[ 77%] Building CXX object CMakeFiles/nchat.dir/src/uimessagedialog.cpp.o
[ 80%] Building CXX object CMakeFiles/nchat.dir/src/uimodel.cpp.o
[ 80%] Building CXX object CMakeFiles/nchat.dir/src/uiscreen.cpp.o
[ 82%] Building CXX object CMakeFiles/nchat.dir/src/uistatusview.cpp.o
[ 82%] Building CXX object CMakeFiles/nchat.dir/src/uitextinputdialog.cpp.o
[ 85%] Building CXX object CMakeFiles/nchat.dir/src/uitopview.cpp.o
[ 85%] Building CXX object CMakeFiles/nchat.dir/src/uiview.cpp.o
[ 88%] Building CXX object CMakeFiles/nchat.dir/src/uiviewbase.cpp.o
[ 91%] Linking CXX executable bin/nchat
[ 91%] Built target nchat
make: *** [Makefile:136: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- nchat

---

Error logs: `aarch64-darwin`

nchat
<pre>[ 62%] Building CXX object CMakeFiles/nchat.dir/src/uifilelistdialog.cpp.o
[ 65%] Building CXX object CMakeFiles/nchat.dir/src/uihelpview.cpp.o
[ 65%] Building CXX object CMakeFiles/nchat.dir/src/uihistoryview.cpp.o
[ 68%] Building CXX object CMakeFiles/nchat.dir/src/uikeyconfig.cpp.o
[ 68%] Building CXX object CMakeFiles/nchat.dir/src/uikeydump.cpp.o
[ 71%] Building CXX object CMakeFiles/nchat.dir/src/uikeyinput.cpp.o
[ 71%] Building CXX object CMakeFiles/nchat.dir/src/uilistborderview.cpp.o
[ 74%] Building CXX object CMakeFiles/nchat.dir/src/uilistdialog.cpp.o
[ 77%] Building CXX object CMakeFiles/nchat.dir/src/uilistview.cpp.o
[ 77%] Building CXX object CMakeFiles/nchat.dir/src/uimessagedialog.cpp.o
[ 80%] Building CXX object CMakeFiles/nchat.dir/src/uimodel.cpp.o
[ 80%] Building CXX object CMakeFiles/nchat.dir/src/uiscreen.cpp.o
[ 82%] Building CXX object CMakeFiles/nchat.dir/src/uistatusview.cpp.o
[ 82%] Building CXX object CMakeFiles/nchat.dir/src/uitextinputdialog.cpp.o
[ 85%] Building CXX object CMakeFiles/nchat.dir/src/uitopview.cpp.o
[ 85%] Building CXX object CMakeFiles/nchat.dir/src/uiview.cpp.o
[ 88%] Building CXX object CMakeFiles/nchat.dir/src/uiviewbase.cpp.o
[ 91%] Linking CXX executable bin/nchat
[ 91%] Built target nchat
make: *** [Makefile:136: all] Error 2</pre>
