From: "SZanko" <SZanko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frozen-containers: 1.2.0-unstable-2026-09-23 -> 1.2.0-unstable-2026-10-09
Date: Thu, 15 Oct 2026 21:38:08 +0000
Message-ID: <572418.c6202818583@nixpkgs.nixlore.dev>
In-Reply-To: <572418@nixpkgs.nixlore.dev>
References: <572418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572418#issuecomment-6202818583
X-GitHub-Login: SZanko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 572418`
Commit: `002df532c1605163b2106f25e223d8336a32dfa6`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- collabora-desktop

  :white_check_mark: 17 packages built:

- collabora-online
- convertx
- eden
- frozen-containers
- gotenberg
- libreoffice (libreoffice-stable)
- libreoffice-collabora
- libreoffice-qt (libreoffice-qt-stable)
- libreoffice-qt-unwrapped (libreoffice-qt-stable-unwrapped)
- libreoffice-unwrapped (libreoffice-stable-unwrapped)
- lomiri.lomiri-docviewer-app
- paperwork
- python313Packages.paperwork-backend
- python313Packages.paperwork-shell
- python314Packages.paperwork-backend
- python314Packages.paperwork-shell
- unoconv

---

collabora-desktop
<pre>  CXX      ../wsd/coda_qt-COOLWSD.o
  CXX      ../wsd/coda_qt-ClientRequestDispatcher.o
  CXX      ../wsd/coda_qt-RequestDetails.o
  CXX      ../wsd/coda_qt-RequestVettingStation.o
  CXX      ../wsd/coda_qt-SlideCache.o
  CXX      ../wsd/coda_qt-Storage.o
  CXX      ../wsd/coda_qt-TileCache.o
  CXX      ../wsd/coda_qt-coolwsd-fork.o
  CXX      ../wsd/coda_qt-dumpWsdState.o
  CXXLD    coda-qt
/nix/store/y5sgl0vvrpbcwgjwpjs60r1hg0gi7i0n-binutils-2.46/bin/ld.bfd: ../net/coda_qt-Socket.o: in function `http::Session::handleIncomingMessage(SocketDisposition&amp;)&#x27;:
/build/source/qt/../net/HttpRequest.hpp:1807:(.text._ZN4http7Session21handleIncomingMessageER17SocketDisposition[_ZN4http7Session21handleIncomingMessageER17SocketDisposition]+0x101): undefined reference to `http::Response::readData(char const*, long)&#x27;
collect2: error: ld returned 1 exit status
make[3]: *** [Makefile:889: coda-qt] Error 1
make[3]: Leaving directory &#x27;/build/source/qt&#x27;
make[2]: *** [Makefile:695: all] Error 2
make[2]: Leaving directory &#x27;/build/source/qt&#x27;
make[1]: *** [Makefile:8945: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:2435: all] Error 2</pre>
