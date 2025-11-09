From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qusb2snes: init at 0.7.35
Date: Sun, 09 Nov 2025 14:51:30 +0000
Message-ID: <459992.c3508425599@nixpkgs.nixlore.dev>
In-Reply-To: <459992@nixpkgs.nixlore.dev>
References: <459992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459992#issuecomment-3508425599
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 459992`
Commit: [`26b2d321717456630e0e7be2a0e4d416645b3be5`](https://github.com/NixOS/nixpkgs/commit/26b2d321717456630e0e7be2a0e4d416645b3be5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/26b2d321717456630e0e7be2a0e4d416645b3be5..pull/459992/head))
Merge: [`3ec0e93c52e47c6357ba496af602e9241304cded`](https://github.com/NixOS/nixpkgs/commit/3ec0e93c52e47c6357ba496af602e9241304cded)

Logs: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/19208425384

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- qusb2snes

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- qusb2snes

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- qusb2snes

---

Error logs: `x86_64-darwin`

qusb2snes
<pre>  162 |     Format format() const;
      |            ^
ui/appui.cpp:75:5: warning: ignoring return value of function declared with &#x27;nodiscard&#x27; attribute [-Wunused-result]
   75 |     translator.load(qApp-&gt;applicationDirPath() + &quot;/i18n/qusb2snes_&quot; + locale + &quot;.qm&quot;);
      |     ^~~~~~~~~~~~~~~
ui/appui.cpp:312:5: warning: ignoring return value of function declared with &#x27;nodiscard&#x27; attribute [-Wunused-result]
  312 |     file.open(QIODevice::ReadOnly);
      |     ^~~~~~~~~ ~~~~~~~~~~~~~~~~~~~
In file included from ui/appuimenu.cpp:10:
./sqpath.h:15:22: warning: unused function &#x27;translationsPath&#x27; [-Wunused-function]
   15 | static const QString translationsPath()
      |                      ^~~~~~~~~~~~~~~~
./sqpath.h:26:22: warning: unused function &#x27;softwareDatasPath&#x27; [-Wunused-function]
   26 | static const QString softwareDatasPath()
      |                      ^~~~~~~~~~~~~~~~~
35 warnings and 2 errors generated.
33 warnings generated.
make: *** [Makefile:1799: appui.o] Error 1
make: *** Waiting for unfinished jobs....
33 warnings generated.</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- qusb2snes

---

Error logs: `aarch64-darwin`

qusb2snes
<pre>      |                                                                     ~~~~~                  ^~~
/nix/store/d8kjnv6jj7hh4qrmr5bghs6jqm259gb2-qtbase-6.10.0/lib/QtCore.framework/Headers/qchar.h:546:90: warning: implicit conversion from &#x27;const char16_t&#x27; to &#x27;char32_t&#x27; may change the meaning of the represented code unit [-Wcharacter-conversion]
  546 |     constexpr inline bool isLowSurrogate() const noexcept { return QChar::isLowSurrogate(ucs); }
      |                                                                    ~~~~~                 ^~~
/nix/store/d8kjnv6jj7hh4qrmr5bghs6jqm259gb2-qtbase-6.10.0/lib/QtCore.framework/Headers/qchar.h:547:84: warning: implicit conversion from &#x27;const char16_t&#x27; to &#x27;char32_t&#x27; may change the meaning of the represented code unit [-Wcharacter-conversion]
  547 |     constexpr inline bool isSurrogate() const noexcept { return QChar::isSurrogate(ucs); }
      |                                                                 ~~~~~              ^~~
In file included from ui/appuiupdate.cpp:10:
In file included from ui/appui.h:29:
In file included from ui/../devices/remoteusb2sneswfactory.h:5:
In file included from ui/../devices/../client/usb2snesclient.h:22:
In file included from /nix/store/nn07g1rr7jwnv3pg8jk99z7993yff02m-qtwebsockets-6.10.0/lib/QtWebSockets.framework/Headers/QtWebSockets:3:
In file included from /nix/store/nn07g1rr7jwnv3pg8jk99z7993yff02m-qtwebsockets-6.10.0/lib/QtWebSockets.framework/Headers/QtWebSocketsDepends:3:
In file included from /nix/store/d8kjnv6jj7hh4qrmr5bghs6jqm259gb2-qtbase-6.10.0/lib/QtCore.framework/Headers/QtCore:116:
In file included from /nix/store/d8kjnv6jj7hh4qrmr5bghs6jqm259gb2-qtbase-6.10.0/lib/QtCore.framework/Headers/qfuture.h:10:
In file included from /nix/store/d8kjnv6jj7hh4qrmr5bghs6jqm259gb2-qtbase-6.10.0/lib/QtCore.framework/Headers/qfutureinterface.h:9:
/nix/store/d8kjnv6jj7hh4qrmr5bghs6jqm259gb2-qtbase-6.10.0/lib/QtCore.framework/Headers/qresultstore.h:114:13: warning: virtual method &#x27;~ResultStoreBase&#x27; is inside a &#x27;final&#x27; class and can never be overridden [-Wunnecessary-virtual-specifier]
  114 |     virtual ~ResultStoreBase();
      |             ^
32 warnings generated.</pre>
