From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] fcitx5 and its addons update to 5.1.16
Date: Mon, 27 Oct 2025 09:00:19 +0000
Message-ID: <455690.c3450164700@nixpkgs.nixlore.dev>
In-Reply-To: <455690@nixpkgs.nixlore.dev>
References: <455690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455690#issuecomment-3450164700
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 455690`
Commit: `471dfbb38ce63541f5d774b59bb2cf3f2a16fd46`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- fcitx5-openbangla-keyboard

  :white_check_mark: 26 packages built:

- fcitx5
- fcitx5-anthy
- fcitx5-bamboo
- fcitx5-chewing
- fcitx5-gtk
- fcitx5-gtk.dev
- fcitx5-hangul
- fcitx5-lua
- fcitx5-m17n
- fcitx5-mcbopomofo
- fcitx5-mozc
- fcitx5-mozc-ut
- fcitx5-rime
- fcitx5-skk
- fcitx5-table-extra
- fcitx5-table-other
- kdePackages.fcitx5-chinese-addons (qt6Packages.fcitx5-chinese-addons)
- kdePackages.fcitx5-configtool (qt6Packages.fcitx5-configtool)
- kdePackages.fcitx5-qt (qt6Packages.fcitx5-qt)
- kdePackages.fcitx5-skk-qt (qt6Packages.fcitx5-skk-qt)
- kdePackages.fcitx5-unikey (qt6Packages.fcitx5-unikey)
- kdePackages.fcitx5-with-addons (qt6Packages.fcitx5-with-addons)
- libime
- libsForQt5.fcitx5-qt (plasma5Packages.fcitx5-qt)
- mlterm
- mlterm-wayland

---

Error logs: `x86_64-linux`

fcitx5-openbangla-keyboard
<pre>patching file src/shared/FileSystem.cpp
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/src/engine/riti/Cargo.lock and /build/cargo-deps-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/513mfnapch6b68m9naw76psxmqck2668-openbangla-keyboard-unstable-2023-07-21/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/513mfnapch6b68m9naw76psxmqck2668-openbangla-keyboard-unstable-2023-07-21/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/513mfnapch6b68m9naw76psxmqck2668-openbangla-keyboard-unstable-2023-07-21/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/513mfnapch6b68m9naw76psxmqck2668-openbangla-keyboard-unstable-2023-07-21/share/doc/OpenBangla-Keyboard -DCMAKE_INSTALL_INFODIR=/nix/store/513mfnapch6b68m9naw76psxmqck2668-openbangla-keyboard-unstable-2023-07-21/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/513mfnapch6b68m9naw76psxmqck2668-openbangla-keyboard-unstable-2023-07-21/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/513mfnapch6b68m9naw76psxmqck2668-openbangla-keyboard-unstable-2023-07-21/include -DCMAKE_INSTALL_SBINDIR=/nix/store/513mfnapch6b68m9naw76psxmqck2668-openbangla-keyboard-unstable-2023-07-21/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/513mfnapch6b68m9naw76psxmqck2668-openbangla-keyboard-unstable-2023-07-21/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/513mfnapch6b68m9naw76psxmqck2668-openbangla-keyboard-unstable-2023-07-21/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/513mfnapch6b68m9naw76psxmqck2668-openbangla-keyboard-unstable-2023-07-21 -DENABLE_FCITX=YES
CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>
