From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_qucs-s:_25.2.0_=E2=86=92_26.2.0?=
Date: Sun, 06 Dec 2026 16:43:17 +0000
Message-ID: <598358.c7460972617@nixpkgs.nixlore.dev>
In-Reply-To: <598358@nixpkgs.nixlore.dev>
References: <598358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598358#issuecomment-7460972617
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin build is already broken on master https://hydra.nixos.org/build/354651613:
```
qucs-s> In file included from /nix/var/nix/builds/nix-81145-321157609/source/qucs/qt3_compat/q3scrollview.cpp:42:
qucs-s> In file included from /nix/store/c38cr0rz1hi1lng5c7dpy0hggwcar75c-qtbase-6.12.0/include/QtWidgets/qwidget.h:1:
qucs-s> /nix/store/c38cr0rz1hi1lng5c7dpy0hggwcar75c-qtbase-6.12.0/include/QtWidgets/qwidget.h:1:15: fatal error: 'QtWidgets/qwidget.h' file not found
qucs-s>     1 | #include_next <QtWidgets/qwidget.h> // IWYU pragma: export
qucs-s>       |               ^~~~~~~~~~~~~~~~~~~~~
qucs-s> [ 22%] Building CXX object qucs/spicecomponents/CMakeFiles/spicecomponents.dir/sp_lib.cpp.o
qucs-s> 1 error generated.
```
