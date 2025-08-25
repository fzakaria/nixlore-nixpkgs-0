From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: extra-cmake-modules: cannot update to latest version?
Date: Mon, 25 Aug 2025 23:37:03 +0000
Message-ID: <436935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436935
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Despite `extra-cmake-modules` [having released version `6.17.0`](https://invent.kde.org/frameworks/extra-cmake-modules/-/tags), the update script (`./maintainers/scripts/fetch-kde-qt.sh`) does not seems to reflect it, and keep it `5.116.0`

I want to update an old package, and getting stuck on
```
       > CMake Error at CMakeLists.txt:18 (find_package):
       >   Could not find a configuration file for package "ECM" that is compatible
       >   with requested version "6.0.0".
       >
       >   The following configuration files were considered but not accepted:
       >
       >     /nix/store/mljr8yq7sa77lkikbr43kac31vdg5svn-extra-cmake-modules-5.116.0/share/ECM/cmake/ECMConfig.cmake, version: 5.116.0
       >
       >
       > 
```

@NixOS/qt-kde

---
GitHub: https://github.com/NixOS/nixpkgs/issues/436935
