From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azahar: 2124.3 -> 2125.0.1, switch to fetchFromGitHub
Date: Fri, 27 Mar 2026 20:51:12 +0000
Message-ID: <504220.c4145185865@nixpkgs.nixlore.dev>
In-Reply-To: <504220@nixpkgs.nixlore.dev>
References: <504220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504220#issuecomment-4145185865
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504220`
Commit: [`c82f1c06c54b59c17e994750001018bbfb0e1247`](https://github.com/NixOS/nixpkgs/commit/c82f1c06c54b59c17e994750001018bbfb0e1247) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c82f1c06c54b59c17e994750001018bbfb0e1247..pull/504220/head))
Merge: [`1160321352cd56fdf9583b2d925ff67b6e82fedc`](https://github.com/NixOS/nixpkgs/commit/1160321352cd56fdf9583b2d925ff67b6e82fedc)

Logs: https://github.com/marcin-serwin/nixpkgs-review-gha/actions/runs/23665830416

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- azahar

---
### `aarch64-linux`

  :x: 1 package failed to build:

- azahar

---

Error logs: `aarch64-linux`

azahar
<pre>-- Found SoundTouch: /nix/store/yrpigga8zzqcw49la9l8mj6xxd2a3jwn-soundtouch-2.4.0/include/soundtouch, /nix/store/yrpigga8zzqcw49la9l8mj6xxd2a3jwn-soundtouch-2.4.0/lib/libSoundTouch.so
-- Found XKB: /nix/store/q41gsy82nh33cnb680znafx7vqz092ac-libxkbcommon-1.13.1/lib/libxkbcommon.so (found suitable version &quot;1.13.1&quot;, minimum required is &quot;0.9.0&quot;)
CMake Warning at /nix/store/gki3dsxkcshgq3hspkxb7xr5d85ly2pa-qtbase-6.10.2/lib/cmake/Qt6/QtPublicDependencyHelpers.cmake:334 (message):
  This project is using headers of the GuiPrivate module and will therefore
  be tied to this specific Qt module build version.  Running this project
  against other versions of the Qt modules may crash at any arbitrary point.
  This is not a bug, but a result of using Qt internals.  You have been
  warned!

  You can disable this warning by setting QT_NO_PRIVATE_MODULE_WARNING to ON.
Call Stack (most recent call first):
  /nix/store/gki3dsxkcshgq3hspkxb7xr5d85ly2pa-qtbase-6.10.2/lib/cmake/Qt6GuiPrivate/Qt6GuiPrivateConfig.cmake:48 (_qt_internal_show_private_module_warning)
  /nix/store/gki3dsxkcshgq3hspkxb7xr5d85ly2pa-qtbase-6.10.2/lib/cmake/Qt6/Qt6Config.cmake:241 (find_package)
  src/citra_qt/CMakeLists.txt:289 (find_package)

-- Creating base bundle target
-- Adding citra_meta to bundle target
-- Adding citra_room_standalone to bundle target
-- Configuring incomplete, errors occurred!</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- azahar

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- azahar

---

Error logs: `aarch64-darwin`

azahar
<pre>--   Found soundtouch, version 2.4.0
-- Found SoundTouch: /nix/store/h1qywpakbmbs3j85yb1364jwkipfbaw9-soundtouch-2.4.0/include/soundtouch, /nix/store/h1qywpakbmbs3j85yb1364jwkipfbaw9-soundtouch-2.4.0/lib/libSoundTouch.dylib
CMake Warning at /nix/store/wjardn0gln6bm81nj5rvqbh62iwg2ybb-qtbase-6.10.2/lib/cmake/Qt6/QtPublicDependencyHelpers.cmake:334 (message):
  This project is using headers of the GuiPrivate module and will therefore
  be tied to this specific Qt module build version.  Running this project
  against other versions of the Qt modules may crash at any arbitrary point.
  This is not a bug, but a result of using Qt internals.  You have been
  warned!

  You can disable this warning by setting QT_NO_PRIVATE_MODULE_WARNING to ON.
Call Stack (most recent call first):
  /nix/store/wjardn0gln6bm81nj5rvqbh62iwg2ybb-qtbase-6.10.2/lib/cmake/Qt6GuiPrivate/Qt6GuiPrivateConfig.cmake:48 (_qt_internal_show_private_module_warning)
  /nix/store/wjardn0gln6bm81nj5rvqbh62iwg2ybb-qtbase-6.10.2/lib/cmake/Qt6/Qt6Config.cmake:241 (find_package)
  src/citra_qt/CMakeLists.txt:289 (find_package)

-- Creating base bundle target
-- Adding citra_meta to bundle target
-- Adding citra_room_standalone to bundle target
-- Configuring incomplete, errors occurred!</pre>
