From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osrm-backend: 6.0.0 -> 26.4.0
Date: Fri, 17 Apr 2026 14:08:19 +0000
Message-ID: <510910.c4268752266@nixpkgs.nixlore.dev>
In-Reply-To: <510910@nixpkgs.nixlore.dev>
References: <510910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510910#issuecomment-4268752266
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 510910`
Commit: `b894a6412bb72e2ac00b6c61ebb8e7b2eacb71ab`

---
### `aarch64-linux`

  :x: 1 package failed to build:

- osmscout-server

  :white_check_mark: 2 packages built:

- nixpkgs-manual
- osrm-backend

---

Error logs: `aarch64-linux`

osmscout-server
<pre>                 from /nix/store/8kqsn9kl7acaqcpdyi0rqfxi4sshngg2-qtbase-5.15.18-dev/include/QtCore/QtCore:70,
                 from /nix/store/hwwch8fz7n4y7flc56i57mc7y6d6j48c-qtdeclarative-5.15.18-dev/include/QtQuick/QtQuickDepends:3,
                 from /nix/store/hwwch8fz7n4y7flc56i57mc7y6d6j48c-qtdeclarative-5.15.18-dev/include/QtQuick/QtQuick:3,
                 from src/main.cpp:17:
/nix/store/8kqsn9kl7acaqcpdyi0rqfxi4sshngg2-qtbase-5.15.18-dev/include/QtCore/qfileinfo.h:139:15: note: declared here
  139 |     QDateTime created() const;
      |               ^~~~~~~
In file included from src/fileselector/filemodel.h:36,
                 from moc_filemodel.cpp:10:
src/fileselector/statfileinfo.h: In member function &#x27;QDateTime StatFileInfo::created() const&#x27;:
src/fileselector/statfileinfo.h:101:58: warning: &#x27;QDateTime QFileInfo::created() const&#x27; is deprecated: Use either birthTime() or metadataChangeTime() [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  101 |     QDateTime created() const { return m_fileInfo.created(); }
      |                                        ~~~~~~~~~~~~~~~~~~^~
In file included from /nix/store/8kqsn9kl7acaqcpdyi0rqfxi4sshngg2-qtbase-5.15.18-dev/include/QtCore/QFileInfo:1,
                 from src/fileselector/statfileinfo.h:36:
/nix/store/8kqsn9kl7acaqcpdyi0rqfxi4sshngg2-qtbase-5.15.18-dev/include/QtCore/qfileinfo.h:139:15: note: declared here
  139 |     QDateTime created() const;
      |               ^~~~~~~
g++ -Wl,-O1 -Wl,-rpath,/nix/store/vsgiq1s7vs1gnym4kxn33z19y02scwxn-qtbase-5.15.18/lib -Wl,-rpath-link,/nix/store/3dddzdan3akp1qmywj7bvirkbbzmrwlh-qtquickcontrols2-5.15.18/lib -Wl,-rpath-link,/nix/store/qj5vfymdy696dyxghn9imjcfhqlwclam-qtdeclarative-5.15.18/lib -Wl,-rpath-link,/nix/store/vsgiq1s7vs1gnym4kxn33z19y02scwxn-qtbase-5.15.18/lib -o osmscout-server-gui src/geomaster.o src/infohub.o src/logger.o src/main.o src/appsettings.o src/mapmanager.o src/modulechecker.o src/servercontroller.o src/serverdbusroot.o src/systemdservice.o src/trackdbusservice.o src/fileselector/filemodel.o src/fileselector/statfileinfo.o qrc_qml_main.o qrc_icons.o qrc_qml_kirigami.o qrc_qmake_qmake_qm_files.o moc_appsettings.o moc_geomaster.o moc_infohub.o moc_logger.o moc_mapmanager.o moc_modulechecker.o moc_servercontroller.o moc_serverdbusroot.o moc_systemdservice.o moc_trackdbusservice.o moc_filemodel.o   -L/nix/store/b3x8pmbbvaa73rpnc5lkcl6dh95syli4-libglvnd-1.7.0/lib /nix/store/3dddzdan3akp1qmywj7bvirkbbzmrwlh-qtquickcontrols2-5.15.18/lib/libQt5QuickControls2.so /nix/store/qj5vfymdy696dyxghn9imjcfhqlwclam-qtdeclarative-5.15.18/lib/libQt5Quick.so /nix/store/vsgiq1s7vs1gnym4kxn33z19y02scwxn-qtbase-5.15.18/lib/libQt5Widgets.so /nix/store/vsgiq1s7vs1gnym4kxn33z19y02scwxn-qtbase-5.15.18/lib/libQt5Gui.so /nix/store/qj5vfymdy696dyxghn9imjcfhqlwclam-qtdeclarative-5.15.18/lib/libQt5QmlModels.so /nix/store/qj5vfymdy696dyxghn9imjcfhqlwclam-qtdeclarative-5.15.18/lib/libQt5Qml.so /nix/store/vsgiq1s7vs1gnym4kxn33z19y02scwxn-qtbase-5.15.18/lib/libQt5Network.so /nix/store/vsgiq1s7vs1gnym4kxn33z19y02scwxn-qtbase-5.15.18/lib/libQt5DBus.so /nix/store/vsgiq1s7vs1gnym4kxn33z19y02scwxn-qtbase-5.15.18/lib/libQt5Core.so -lGL -pthread
make[1]: Leaving directory &#x27;/build/source/gui&#x27;</pre>

osmscout-server fails on master too.
