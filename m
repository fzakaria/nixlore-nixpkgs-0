From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] johnny: move icon to spec-compliant location
Date: Tue, 03 Mar 2026 01:36:56 +0000
Message-ID: <495979.c3988053979@nixpkgs.nixlore.dev>
In-Reply-To: <495979@nixpkgs.nixlore.dev>
References: <495979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495979#issuecomment-3988053979
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 495979`
Commit: [`ba00ceb0adcace3308393b357e1e1a836ef42490`](https://github.com/NixOS/nixpkgs/commit/ba00ceb0adcace3308393b357e1e1a836ef42490) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ba00ceb0adcace3308393b357e1e1a836ef42490..pull/495979/head))
Merge: [`aeb8c82478c8bb9d86eeae0a970835ea847fd1d0`](https://github.com/NixOS/nixpkgs/commit/aeb8c82478c8bb9d86eeae0a970835ea847fd1d0)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/22604051080

---
### `x86_64-linux`

  :x: 1 package failed to build:

- johnny

---

Error logs: `x86_64-linux`

johnny
<pre> 1354 | QList&lt;Key&gt; QMap&lt;Key, T&gt;::uniqueKeys() const
      |            ^~~~~~~~~~~~
g++ -c -pipe -O2 -D_REENTRANT -Wall -Wextra -fPIC -DAPP_VERSION=\&quot;2.2\&quot; -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -Isrc -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtWidgets -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtGui -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtCore -I. -I/nix/store/3drkfkyzxfb9rcpnv1xy0nvdj78qngy8-libglvnd-1.7.0-dev/include -I. -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/mkspecs/linux-g++ -o moc_hashtypechecker.o moc_hashtypechecker.cpp
g++ -c -pipe -O2 -D_REENTRANT -Wall -Wextra -fPIC -DAPP_VERSION=\&quot;2.2\&quot; -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -Isrc -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtWidgets -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtGui -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtCore -I. -I/nix/store/3drkfkyzxfb9rcpnv1xy0nvdj78qngy8-libglvnd-1.7.0-dev/include -I. -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/mkspecs/linux-g++ -o moc_textlabel.o moc_textlabel.cpp
g++ -c -pipe -O2 -D_REENTRANT -Wall -Wextra -fPIC -DAPP_VERSION=\&quot;2.2\&quot; -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -Isrc -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtWidgets -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtGui -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtCore -I. -I/nix/store/3drkfkyzxfb9rcpnv1xy0nvdj78qngy8-libglvnd-1.7.0-dev/include -I. -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/mkspecs/linux-g++ -o moc_johnhandler.o moc_johnhandler.cpp
g++ -c -pipe -O2 -D_REENTRANT -Wall -Wextra -fPIC -DAPP_VERSION=\&quot;2.2\&quot; -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -Isrc -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtWidgets -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtGui -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtCore -I. -I/nix/store/3drkfkyzxfb9rcpnv1xy0nvdj78qngy8-libglvnd-1.7.0-dev/include -I. -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/mkspecs/linux-g++ -o moc_johnattack.o moc_johnattack.cpp
g++ -c -pipe -O2 -D_REENTRANT -Wall -Wextra -fPIC -DAPP_VERSION=\&quot;2.2\&quot; -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -Isrc -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtWidgets -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtGui -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtCore -I. -I/nix/store/3drkfkyzxfb9rcpnv1xy0nvdj78qngy8-libglvnd-1.7.0-dev/include -I. -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/mkspecs/linux-g++ -o moc_menu.o moc_menu.cpp
g++ -c -pipe -O2 -D_REENTRANT -Wall -Wextra -fPIC -DAPP_VERSION=\&quot;2.2\&quot; -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -Isrc -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtWidgets -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtGui -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtCore -I. -I/nix/store/3drkfkyzxfb9rcpnv1xy0nvdj78qngy8-libglvnd-1.7.0-dev/include -I. -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/mkspecs/linux-g++ -o moc_tabwidget.o moc_tabwidget.cpp
g++ -c -pipe -O2 -D_REENTRANT -Wall -Wextra -fPIC -DAPP_VERSION=\&quot;2.2\&quot; -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -Isrc -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtWidgets -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtGui -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtCore -I. -I/nix/store/3drkfkyzxfb9rcpnv1xy0nvdj78qngy8-libglvnd-1.7.0-dev/include -I. -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/mkspecs/linux-g++ -o moc_hashsortfilterproxymodel.o moc_hashsortfilterproxymodel.cpp
g++ -c -pipe -O2 -D_REENTRANT -Wall -Wextra -fPIC -DAPP_VERSION=\&quot;2.2\&quot; -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -Isrc -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtWidgets -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtGui -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtCore -I. -I/nix/store/3drkfkyzxfb9rcpnv1xy0nvdj78qngy8-libglvnd-1.7.0-dev/include -I. -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/mkspecs/linux-g++ -o moc_passwordfilemodel.o moc_passwordfilemodel.cpp
g++ -c -pipe -O2 -D_REENTRANT -Wall -Wextra -fPIC -DAPP_VERSION=\&quot;2.2\&quot; -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -Isrc -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtWidgets -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtGui -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtCore -I. -I/nix/store/3drkfkyzxfb9rcpnv1xy0nvdj78qngy8-libglvnd-1.7.0-dev/include -I. -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/mkspecs/linux-g++ -o moc_openotherformatfiledialog.o moc_openotherformatfiledialog.cpp
g++ -Wl,-O1 -Wl,-rpath,/nix/store/p7271wvnp99nxj445hc2a2zgwf740v0w-qtbase-5.15.18/lib -o johnny main.o mainwindow.o translator.o johnprocess.o hashtypechecker.o textlabel.o johnhandler.o johnattack.o menu.o tabwidget.o johnsession.o hashsortfilterproxymodel.o passwordfilemodel.o openotherformatfiledialog.o qrc_resources.o moc_mainwindow.o moc_johnprocess.o moc_hashtypechecker.o moc_textlabel.o moc_johnhandler.o moc_johnattack.o moc_menu.o moc_tabwidget.o moc_hashsortfilterproxymodel.o moc_passwordfilemodel.o moc_openotherformatfiledialog.o   -L/nix/store/wwckb31fcbwj479g7qwcb3b7cv6416pf-libglvnd-1.7.0/lib /nix/store/p7271wvnp99nxj445hc2a2zgwf740v0w-qtbase-5.15.18/lib/libQt5Widgets.so /nix/store/p7271wvnp99nxj445hc2a2zgwf740v0w-qtbase-5.15.18/lib/libQt5Gui.so /nix/store/p7271wvnp99nxj445hc2a2zgwf740v0w-qtbase-5.15.18/lib/libQt5Core.so -lGL -pthread
Running phase: glibPreInstallPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;glibPreInstallPhase&quot; }
Running phase: glibPreInstallPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;glibPreInstallPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
magick: unable to open image &#x27;/nix/store/2zxinykjk03hyvzlixvw2d3dzs8q91nx-johnny-2.2/share/icons/hicolor/512x512/apps/johnny.png&#x27;: No such file or directory @ error/blob.c/OpenBlob/3596.
magick: WriteBlob Failed `/nix/store/2zxinykjk03hyvzlixvw2d3dzs8q91nx-johnny-2.2/share/icons/hicolor/512x512/apps/johnny.png&#x27; @ error/png.c/MagickPNGError/1305.</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- johnny

---

Error logs: `aarch64-linux`

johnny
<pre>      |            ^~~~~~~~~~~~
g++ -c -pipe -O2 -D_REENTRANT -Wall -Wextra -fPIC -DAPP_VERSION=\&quot;2.2\&quot; -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -Isrc -I/nix/store/kqi1d81ws6f2z3j7fngwpqnb986c76ah-qtbase-5.15.18-dev/include/QtWidgets -I/nix/store/kqi1d81ws6f2z3j7fngwpqnb986c76ah-qtbase-5.15.18-dev/include/QtGui -I/nix/store/kqi1d81ws6f2z3j7fngwpqnb986c76ah-qtbase-5.15.18-dev/include/QtCore -I. -I/nix/store/hpdbg5n5xyq76zc9hx6kixvmjgvzlkrw-libglvnd-1.7.0-dev/include -I. -I/nix/store/kqi1d81ws6f2z3j7fngwpqnb986c76ah-qtbase-5.15.18-dev/mkspecs/linux-g++ -o moc_johnprocess.o moc_johnprocess.cpp
g++ -c -pipe -O2 -D_REENTRANT -Wall -Wextra -fPIC -DAPP_VERSION=\&quot;2.2\&quot; -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -Isrc -I/nix/store/kqi1d81ws6f2z3j7fngwpqnb986c76ah-qtbase-5.15.18-dev/include/QtWidgets -I/nix/store/kqi1d81ws6f2z3j7fngwpqnb986c76ah-qtbase-5.15.18-dev/include/QtGui -I/nix/store/kqi1d81ws6f2z3j7fngwpqnb986c76ah-qtbase-5.15.18-dev/include/QtCore -I. -I/nix/store/hpdbg5n5xyq76zc9hx6kixvmjgvzlkrw-libglvnd-1.7.0-dev/include -I. -I/nix/store/kqi1d81ws6f2z3j7fngwpqnb986c76ah-qtbase-5.15.18-dev/mkspecs/linux-g++ -o moc_hashtypechecker.o moc_hashtypechecker.cpp
g++ -c -pipe -O2 -D_REENTRANT -Wall -Wextra -fPIC -DAPP_VERSION=\&quot;2.2\&quot; -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -Isrc -I/nix/store/kqi1d81ws6f2z3j7fngwpqnb986c76ah-qtbase-5.15.18-dev/include/QtWidgets -I/nix/store/kqi1d81ws6f2z3j7fngwpqnb986c76ah-qtbase-5.15.18-dev/include/QtGui -I/nix/store/kqi1d81ws6f2z3j7fngwpqnb986c76ah-qtbase-5.15.18-dev/include/QtCore -I. -I/nix/store/hpdbg5n5xyq76zc9hx6kixvmjgvzlkrw-libglvnd-1.7.0-dev/include -I. -I/nix/store/kqi1d81ws6f2z3j7fngwpqnb986c76ah-qtbase-5.15.18-dev/mkspecs/linux-g++ -o moc_textlabel.o moc_textlabel.cpp
g++ -c -pipe -O2 -D_REENTRANT -Wall -Wextra -fPIC -DAPP_VERSION=\&quot;2.2\&quot; -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -Isrc -I/nix/store/kqi1d81ws6f2z3j7fngwpqnb986c76ah-qtbase-5.15.18-dev/include/QtWidgets -I/nix/store/kqi1d81ws6f2z3j7fngwpqnb986c76ah-qtbase-5.15.18-dev/include/QtGui -I/nix/store/kqi1d81ws6f2z3j7fngwpqnb986c76ah-qtbase-5.15.18-dev/include/QtCore -I. -I/nix/store/hpdbg5n5xyq76zc9hx6kixvmjgvzlkrw-libglvnd-1.7.0-dev/include -I. -I/nix/store/kqi1d81ws6f2z3j7fngwpqnb986c76ah-qtbase-5.15.18-dev/mkspecs/linux-g++ -o moc_johnhandler.o moc_johnhandler.cpp
g++ -c -pipe -O2 -D_REENTRANT -Wall -Wextra -fPIC -DAPP_VERSION=\&quot;2.2\&quot; -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -Isrc -I/nix/store/kqi1d81ws6f2z3j7fngwpqnb986c76ah-qtbase-5.15.18-dev/include/QtWidgets -I/nix/store/kqi1d81ws6f2z3j7fngwpqnb986c76ah-qtbase-5.15.18-dev/include/QtGui -I/nix/store/kqi1d81ws6f2z3j7fngwpqnb986c76ah-qtbase-5.15.18-dev/include/QtCore -I. -I/nix/store/hpdbg5n5xyq76zc9hx6kixvmjgvzlkrw-libglvnd-1.7.0-dev/include -I. -I/nix/store/kqi1d81ws6f2z3j7fngwpqnb986c76ah-qtbase-5.15.18-dev/mkspecs/linux-g++ -o moc_johnattack.o moc_johnattack.cpp
g++ -c -pipe -O2 -D_REENTRANT -Wall -Wextra -fPIC -DAPP_VERSION=\&quot;2.2\&quot; -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -Isrc -I/nix/store/kqi1d81ws6f2z3j7fngwpqnb986c76ah-qtbase-5.15.18-dev/include/QtWidgets -I/nix/store/kqi1d81ws6f2z3j7fngwpqnb986c76ah-qtbase-5.15.18-dev/include/QtGui -I/nix/store/kqi1d81ws6f2z3j7fngwpqnb986c76ah-qtbase-5.15.18-dev/include/QtCore -I. -I/nix/store/hpdbg5n5xyq76zc9hx6kixvmjgvzlkrw-libglvnd-1.7.0-dev/include -I. -I/nix/store/kqi1d81ws6f2z3j7fngwpqnb986c76ah-qtbase-5.15.18-dev/mkspecs/linux-g++ -o moc_menu.o moc_menu.cpp
g++ -c -pipe -O2 -D_REENTRANT -Wall -Wextra -fPIC -DAPP_VERSION=\&quot;2.2\&quot; -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -Isrc -I/nix/store/kqi1d81ws6f2z3j7fngwpqnb986c76ah-qtbase-5.15.18-dev/include/QtWidgets -I/nix/store/kqi1d81ws6f2z3j7fngwpqnb986c76ah-qtbase-5.15.18-dev/include/QtGui -I/nix/store/kqi1d81ws6f2z3j7fngwpqnb986c76ah-qtbase-5.15.18-dev/include/QtCore -I. -I/nix/store/hpdbg5n5xyq76zc9hx6kixvmjgvzlkrw-libglvnd-1.7.0-dev/include -I. -I/nix/store/kqi1d81ws6f2z3j7fngwpqnb986c76ah-qtbase-5.15.18-dev/mkspecs/linux-g++ -o moc_tabwidget.o moc_tabwidget.cpp
g++ -c -pipe -O2 -D_REENTRANT -Wall -Wextra -fPIC -DAPP_VERSION=\&quot;2.2\&quot; -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -Isrc -I/nix/store/kqi1d81ws6f2z3j7fngwpqnb986c76ah-qtbase-5.15.18-dev/include/QtWidgets -I/nix/store/kqi1d81ws6f2z3j7fngwpqnb986c76ah-qtbase-5.15.18-dev/include/QtGui -I/nix/store/kqi1d81ws6f2z3j7fngwpqnb986c76ah-qtbase-5.15.18-dev/include/QtCore -I. -I/nix/store/hpdbg5n5xyq76zc9hx6kixvmjgvzlkrw-libglvnd-1.7.0-dev/include -I. -I/nix/store/kqi1d81ws6f2z3j7fngwpqnb986c76ah-qtbase-5.15.18-dev/mkspecs/linux-g++ -o moc_hashsortfilterproxymodel.o moc_hashsortfilterproxymodel.cpp
g++ -c -pipe -O2 -D_REENTRANT -Wall -Wextra -fPIC -DAPP_VERSION=\&quot;2.2\&quot; -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -Isrc -I/nix/store/kqi1d81ws6f2z3j7fngwpqnb986c76ah-qtbase-5.15.18-dev/include/QtWidgets -I/nix/store/kqi1d81ws6f2z3j7fngwpqnb986c76ah-qtbase-5.15.18-dev/include/QtGui -I/nix/store/kqi1d81ws6f2z3j7fngwpqnb986c76ah-qtbase-5.15.18-dev/include/QtCore -I. -I/nix/store/hpdbg5n5xyq76zc9hx6kixvmjgvzlkrw-libglvnd-1.7.0-dev/include -I. -I/nix/store/kqi1d81ws6f2z3j7fngwpqnb986c76ah-qtbase-5.15.18-dev/mkspecs/linux-g++ -o moc_passwordfilemodel.o moc_passwordfilemodel.cpp
g++ -c -pipe -O2 -D_REENTRANT -Wall -Wextra -fPIC -DAPP_VERSION=\&quot;2.2\&quot; -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -Isrc -I/nix/store/kqi1d81ws6f2z3j7fngwpqnb986c76ah-qtbase-5.15.18-dev/include/QtWidgets -I/nix/store/kqi1d81ws6f2z3j7fngwpqnb986c76ah-qtbase-5.15.18-dev/include/QtGui -I/nix/store/kqi1d81ws6f2z3j7fngwpqnb986c76ah-qtbase-5.15.18-dev/include/QtCore -I. -I/nix/store/hpdbg5n5xyq76zc9hx6kixvmjgvzlkrw-libglvnd-1.7.0-dev/include -I. -I/nix/store/kqi1d81ws6f2z3j7fngwpqnb986c76ah-qtbase-5.15.18-dev/mkspecs/linux-g++ -o moc_openotherformatfiledialog.o moc_openotherformatfiledialog.cpp
g++ -Wl,-O1 -Wl,-rpath,/nix/store/ldl7i1ldidxkkqdivwi2k9vidi9hsbrl-qtbase-5.15.18/lib -o johnny main.o mainwindow.o translator.o johnprocess.o hashtypechecker.o textlabel.o johnhandler.o johnattack.o menu.o tabwidget.o johnsession.o hashsortfilterproxymodel.o passwordfilemodel.o openotherformatfiledialog.o qrc_resources.o moc_mainwindow.o moc_johnprocess.o moc_hashtypechecker.o moc_textlabel.o moc_johnhandler.o moc_johnattack.o moc_menu.o moc_tabwidget.o moc_hashsortfilterproxymodel.o moc_passwordfilemodel.o moc_openotherformatfiledialog.o   -L/nix/store/c63alr7rhak4lr5x7cbcd89v6wnk7m5l-libglvnd-1.7.0/lib /nix/store/ldl7i1ldidxkkqdivwi2k9vidi9hsbrl-qtbase-5.15.18/lib/libQt5Widgets.so /nix/store/ldl7i1ldidxkkqdivwi2k9vidi9hsbrl-qtbase-5.15.18/lib/libQt5Gui.so /nix/store/ldl7i1ldidxkkqdivwi2k9vidi9hsbrl-qtbase-5.15.18/lib/libQt5Core.so -lGL -pthread
Running phase: glibPreInstallPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;glibPreInstallPhase&quot; }
Running phase: glibPreInstallPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;glibPreInstallPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
magick: unable to open image &#x27;/nix/store/ncsag669zg48i7yiypr2jfzqg2zck4c4-johnny-2.2/share/icons/hicolor/512x512/apps/johnny.png&#x27;: No such file or directory @ error/blob.c/OpenBlob/3596.
magick: WriteBlob Failed `/nix/store/ncsag669zg48i7yiypr2jfzqg2zck4c4-johnny-2.2/share/icons/hicolor/512x512/apps/johnny.png&#x27; @ error/png.c/MagickPNGError/1305.</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
