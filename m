From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qtpass: 1.7.0 -> 1.8.3, build with Qt 6
Date: Sun, 27 Sep 2026 14:07:33 +0000
Message-ID: <564728.c5856568955@nixpkgs.nixlore.dev>
In-Reply-To: <564728@nixpkgs.nixlore.dev>
References: <564728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564728#issuecomment-5856568955
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 564728`
Commit: `91067078cb42b1be8237d91763c862f2519298f4`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- qtpass

---

qtpass
<pre>g++ -c -pipe -DSINGLE_APP=1 -O2 -fPIC -std=gnu++1z -Wall -Wextra -Wno-unknown-pragmas -D_REENTRANT -DVERSION=&quot;\&quot;1.8.1\&quot;&quot; -DQT_NO_DEBUG_OUTPUT -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -I/nix/store/znhanpma0jihwbw5l6zs8yc25yng7clp-qtbase-6.11.2/include/QtWidgets -I/nix/store/znhanpma0jihwbw5l6zs8yc25yng7clp-qtbase-6.11.2/include/QtGui -I/nix/store/znhanpma0jihwbw5l6zs8yc25yng7clp-qtbase-6.11.2/include/QtNetwork -I/nix/store/znhanpma0jihwbw5l6zs8yc25yng7clp-qtbase-6.11.2/include/QtCore -I. -I. -I/nix/store/znhanpma0jihwbw5l6zs8yc25yng7clp-qtbase-6.11.2/mkspecs/linux-g++ -o gpgkeystate.o gpgkeystate.cpp
g++ -c -pipe -DSINGLE_APP=1 -O2 -fPIC -std=gnu++1z -Wall -Wextra -Wno-unknown-pragmas -D_REENTRANT -DVERSION=&quot;\&quot;1.8.1\&quot;&quot; -DQT_NO_DEBUG_OUTPUT -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -I/nix/store/znhanpma0jihwbw5l6zs8yc25yng7clp-qtbase-6.11.2/include/QtWidgets -I/nix/store/znhanpma0jihwbw5l6zs8yc25yng7clp-qtbase-6.11.2/include/QtGui -I/nix/store/znhanpma0jihwbw5l6zs8yc25yng7clp-qtbase-6.11.2/include/QtNetwork -I/nix/store/znhanpma0jihwbw5l6zs8yc25yng7clp-qtbase-6.11.2/include/QtCore -I. -I. -I/nix/store/znhanpma0jihwbw5l6zs8yc25yng7clp-qtbase-6.11.2/mkspecs/linux-g++ -o realpass.o realpass.cpp
g++ -c -pipe -DSINGLE_APP=1 -O2 -fPIC -std=gnu++1z -Wall -Wextra -Wno-unknown-pragmas -D_REENTRANT -DVERSION=&quot;\&quot;1.8.1\&quot;&quot; -DQT_NO_DEBUG_OUTPUT -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -I/nix/store/znhanpma0jihwbw5l6zs8yc25yng7clp-qtbase-6.11.2/include/QtWidgets -I/nix/store/znhanpma0jihwbw5l6zs8yc25yng7clp-qtbase-6.11.2/include/QtGui -I/nix/store/znhanpma0jihwbw5l6zs8yc25yng7clp-qtbase-6.11.2/include/QtNetwork -I/nix/store/znhanpma0jihwbw5l6zs8yc25yng7clp-qtbase-6.11.2/include/QtCore -I. -I. -I/nix/store/znhanpma0jihwbw5l6zs8yc25yng7clp-qtbase-6.11.2/mkspecs/linux-g++ -o imitatepass.o imitatepass.cpp
g++ -c -pipe -DSINGLE_APP=1 -O2 -fPIC -std=gnu++1z -Wall -Wextra -Wno-unknown-pragmas -D_REENTRANT -DVERSION=&quot;\&quot;1.8.1\&quot;&quot; -DQT_NO_DEBUG_OUTPUT -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -I/nix/store/znhanpma0jihwbw5l6zs8yc25yng7clp-qtbase-6.11.2/include/QtWidgets -I/nix/store/znhanpma0jihwbw5l6zs8yc25yng7clp-qtbase-6.11.2/include/QtGui -I/nix/store/znhanpma0jihwbw5l6zs8yc25yng7clp-qtbase-6.11.2/include/QtNetwork -I/nix/store/znhanpma0jihwbw5l6zs8yc25yng7clp-qtbase-6.11.2/include/QtCore -I. -I. -I/nix/store/znhanpma0jihwbw5l6zs8yc25yng7clp-qtbase-6.11.2/mkspecs/linux-g++ -o executor.o executor.cpp
g++ -c -pipe -DSINGLE_APP=1 -O2 -fPIC -std=gnu++1z -Wall -Wextra -Wno-unknown-pragmas -D_REENTRANT -DVERSION=&quot;\&quot;1.8.1\&quot;&quot; -DQT_NO_DEBUG_OUTPUT -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -I/nix/store/znhanpma0jihwbw5l6zs8yc25yng7clp-qtbase-6.11.2/include/QtWidgets -I/nix/store/znhanpma0jihwbw5l6zs8yc25yng7clp-qtbase-6.11.2/include/QtGui -I/nix/store/znhanpma0jihwbw5l6zs8yc25yng7clp-qtbase-6.11.2/include/QtNetwork -I/nix/store/znhanpma0jihwbw5l6zs8yc25yng7clp-qtbase-6.11.2/include/QtCore -I. -I. -I/nix/store/znhanpma0jihwbw5l6zs8yc25yng7clp-qtbase-6.11.2/mkspecs/linux-g++ -o simpletransaction.o simpletransaction.cpp
g++ -c -pipe -DSINGLE_APP=1 -O2 -fPIC -std=gnu++1z -Wall -Wextra -Wno-unknown-pragmas -D_REENTRANT -DVERSION=&quot;\&quot;1.8.1\&quot;&quot; -DQT_NO_DEBUG_OUTPUT -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -I/nix/store/znhanpma0jihwbw5l6zs8yc25yng7clp-qtbase-6.11.2/include/QtWidgets -I/nix/store/znhanpma0jihwbw5l6zs8yc25yng7clp-qtbase-6.11.2/include/QtGui -I/nix/store/znhanpma0jihwbw5l6zs8yc25yng7clp-qtbase-6.11.2/include/QtNetwork -I/nix/store/znhanpma0jihwbw5l6zs8yc25yng7clp-qtbase-6.11.2/include/QtCore -I. -I. -I/nix/store/znhanpma0jihwbw5l6zs8yc25yng7clp-qtbase-6.11.2/mkspecs/linux-g++ -o filecontent.o filecontent.cpp
g++ -c -pipe -DSINGLE_APP=1 -O2 -fPIC -std=gnu++1z -Wall -Wextra -Wno-unknown-pragmas -D_REENTRANT -DVERSION=&quot;\&quot;1.8.1\&quot;&quot; -DQT_NO_DEBUG_OUTPUT -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -I/nix/store/znhanpma0jihwbw5l6zs8yc25yng7clp-qtbase-6.11.2/include/QtWidgets -I/nix/store/znhanpma0jihwbw5l6zs8yc25yng7clp-qtbase-6.11.2/include/QtGui -I/nix/store/znhanpma0jihwbw5l6zs8yc25yng7clp-qtbase-6.11.2/include/QtNetwork -I/nix/store/znhanpma0jihwbw5l6zs8yc25yng7clp-qtbase-6.11.2/include/QtCore -I. -I. -I/nix/store/znhanpma0jihwbw5l6zs8yc25yng7clp-qtbase-6.11.2/mkspecs/linux-g++ -o qtpass.o qtpass.cpp
g++ -c -pipe -DSINGLE_APP=1 -O2 -fPIC -std=gnu++1z -Wall -Wextra -Wno-unknown-pragmas -D_REENTRANT -DVERSION=&quot;\&quot;1.8.1\&quot;&quot; -DQT_NO_DEBUG_OUTPUT -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -I/nix/store/znhanpma0jihwbw5l6zs8yc25yng7clp-qtbase-6.11.2/include/QtWidgets -I/nix/store/znhanpma0jihwbw5l6zs8yc25yng7clp-qtbase-6.11.2/include/QtGui -I/nix/store/znhanpma0jihwbw5l6zs8yc25yng7clp-qtbase-6.11.2/include/QtNetwork -I/nix/store/znhanpma0jihwbw5l6zs8yc25yng7clp-qtbase-6.11.2/include/QtCore -I. -I. -I/nix/store/znhanpma0jihwbw5l6zs8yc25yng7clp-qtbase-6.11.2/mkspecs/linux-g++ -o profileinit.o profileinit.cpp
g++ -c -pipe -DSINGLE_APP=1 -O2 -fPIC -std=gnu++1z -Wall -Wextra -Wno-unknown-pragmas -D_REENTRANT -DVERSION=&quot;\&quot;1.8.1\&quot;&quot; -DQT_NO_DEBUG_OUTPUT -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -I/nix/store/znhanpma0jihwbw5l6zs8yc25yng7clp-qtbase-6.11.2/include/QtWidgets -I/nix/store/znhanpma0jihwbw5l6zs8yc25yng7clp-qtbase-6.11.2/include/QtGui -I/nix/store/znhanpma0jihwbw5l6zs8yc25yng7clp-qtbase-6.11.2/include/QtNetwork -I/nix/store/znhanpma0jihwbw5l6zs8yc25yng7clp-qtbase-6.11.2/include/QtCore -I. -I. -I/nix/store/znhanpma0jihwbw5l6zs8yc25yng7clp-qtbase-6.11.2/mkspecs/linux-g++ -o singleapplication.o singleapplication.cpp
/nix/store/znhanpma0jihwbw5l6zs8yc25yng7clp-qtbase-6.11.2/libexec/rcc -name resources ../resources.qrc -o qrc_resources.cpp
Detected locale &quot;C&quot; with character encoding &quot;ANSI_X3.4-1968&quot;, which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to &quot;C.UTF-8&quot; instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
/nix/store/znhanpma0jihwbw5l6zs8yc25yng7clp-qtbase-6.11.2/bin/lrelease ../localization/localization_lb_LU.ts -qm .qm/localization_lb_LU.qm
/nix/store/svx59425zxp552p2b8gm11qj5r09b56i-bash-5.3p15/bin/bash: line 1: /nix/store/znhanpma0jihwbw5l6zs8yc25yng7clp-qtbase-6.11.2/bin/lrelease: No such file or directory
make[1]: *** [Makefile:969: .qm/localization_lb_LU.qm] Error 127
make[1]: *** Waiting for unfinished jobs....
make[1]: Leaving directory &#x27;/build/source/src&#x27;
make: *** [Makefile:49: sub-src-make_first] Error 2</pre>
