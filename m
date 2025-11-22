From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: dwarf-fortress-full
Date: Sat, 22 Nov 2025 09:55:01 +0000
Message-ID: <463961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463961
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

`nix-build -A dwarf-fortress-full`, nixpkgs 2f1947e1973af87a69adc9d23aa103f081bdb51f (also on current nixos-unstable channel).

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.




### Relevant log output

```console
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/hw0wgwdf6brkw1pz22sck0d6vmvq19fy-dwarf-fortress-53.03
checking for references to /build/ in /nix/store/hw0wgwdf6brkw1pz22sck0d6vmvq19fy-dwarf-fortress-53.03...
patching script interpreter paths in /nix/store/hw0wgwdf6brkw1pz22sck0d6vmvq19fy-dwarf-fortress-53.03
stripping (with command strip and flags -S -p) in  /nix/store/hw0wgwdf6brkw1pz22sck0d6vmvq19fy-dwarf-fortress-53.03/bin
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
spawn env NIXPKGS_DF_OPTS=debug xvfb-run /nix/store/hw0wgwdf6brkw1pz22sck0d6vmvq19fy-dwarf-fortress-53.03/bin/dfhack

/------------------------------------------------------------------------------\
| Hello from the nixpkgs Dwarf Fortress wrapper!                               |
|                                                                              |
| Using the following Dwarf Fortress overlay directory as NIXPKGS_DF_HOME:     |
| /build/dwarf-fortress.sShaaO/.local/share/df_linux                           |
|                                                                              |
| If you make any changes in it, don't forget to clean it when updating the    |
| game version! We detect changes if data directories are symbolic links.      |
|                                                                              |
| Even though we do our best on our own, this script may miss some. Submit a   |
| pull request if there are any that become a problem.                         |
|                                                                              |
| We started with the following nixpkgs launch options as NIXPKGS_DF_OPTS:     |
| debug=1,fmod=0                                                               |
|                                                                              |
| If you want to try fmod over SDL_mixer, set NIXPKGS_DF_OPTS=fmod.            |
\------------------------------------------------------------------------------/
[nixpkgs] Linking: /build/dwarf-fortress.sShaaO/.local/share/df_linux/dwarfort -> /nix/store/9ry04bq9dqhj0rm4h2yyqdq82i5hasxg-dwarf-fortress-env-53.03/dwarfort
[nixpkgs] Cleaning up: /build/dwarf-fortress.sShaaO/.local/share/df_linux/dwarfort.exe
[nixpkgs] Cleaning up: /build/dwarf-fortress.sShaaO/.local/share/df_linux/df
[nixpkgs] Linking: /build/dwarf-fortress.sShaaO/.local/share/df_linux/libdfhooks.so -> /nix/store/9ry04bq9dqhj0rm4h2yyqdq82i5hasxg-dwarf-fortress-env-53.03/libdfhooks.so
[nixpkgs] Linking: /build/dwarf-fortress.sShaaO/.local/share/df_linux/libdfhooks_dfhack.so -> /nix/store/9ry04bq9dqhj0rm4h2yyqdq82i5hasxg-dwarf-fortress-env-53.03/libdfhooks_dfhack.so
[nixpkgs] Cleaning up: /build/dwarf-fortress.sShaaO/.local/share/df_linux/libfmod.so.13
[nixpkgs] Cleaning up: /build/dwarf-fortress.sShaaO/.local/share/df_linux/libfmod_plugin.so
[nixpkgs] Linking: /build/dwarf-fortress.sShaaO/.local/share/df_linux/libg_src_lib.so -> /nix/store/9ry04bq9dqhj0rm4h2yyqdq82i5hasxg-dwarf-fortress-env-53.03/libg_src_lib.so
[nixpkgs] Linking: /build/dwarf-fortress.sShaaO/.local/share/df_linux/libsdl_mixer_plugin.so -> /nix/store/9ry04bq9dqhj0rm4h2yyqdq82i5hasxg-dwarf-fortress-env-53.03/libsdl_mixer_plugin.so
[nixpkgs] Cleaning up: /build/dwarf-fortress.sShaaO/.local/share/df_linux/libs
[nixpkgs] Cleaning up: /build/dwarf-fortress.sShaaO/.local/share/df_linux/raw
[nixpkgs] Linking: /build/dwarf-fortress.sShaaO/.local/share/df_linux/data/init/announcements.txt -> /nix/store/9ry04bq9dqhj0rm4h2yyqdq82i5hasxg-dwarf-fortress-env-53.03/data/init/announcements.txt
[nixpkgs] Linking: /build/dwarf-fortress.sShaaO/.local/share/df_linux/data/init/arena.txt -> /nix/store/9ry04bq9dqhj0rm4h2yyqdq82i5hasxg-dwarf-fortress-env-53.03/data/init/arena.txt
[nixpkgs] Linking: /build/dwarf-fortress.sShaaO/.local/share/df_linux/data/init/colors.txt -> /nix/store/9ry04bq9dqhj0rm4h2yyqdq82i5hasxg-dwarf-fortress-env-53.03/data/init/colors.txt
[nixpkgs] Linking: /build/dwarf-fortress.sShaaO/.local/share/df_linux/data/init/d_init_default.txt -> /nix/store/9ry04bq9dqhj0rm4h2yyqdq82i5hasxg-dwarf-fortress-env-53.03/data/init/d_init_default.txt
[nixpkgs] Linking: /build/dwarf-fortress.sShaaO/.local/share/df_linux/data/init/generators.lua -> /nix/store/9ry04bq9dqhj0rm4h2yyqdq82i5hasxg-dwarf-fortress-env-53.03/data/init/generators.lua
[nixpkgs] Linking: /build/dwarf-fortress.sShaaO/.local/share/df_linux/data/init/globals.lua -> /nix/store/9ry04bq9dqhj0rm4h2yyqdq82i5hasxg-dwarf-fortress-env-53.03/data/init/globals.lua
[nixpkgs] Linking: /build/dwarf-fortress.sShaaO/.local/share/df_linux/data/init/init_default.txt -> /nix/store/9ry04bq9dqhj0rm4h2yyqdq82i5hasxg-dwarf-fortress-env-53.03/data/init/init_default.txt
[nixpkgs] Linking: /build/dwarf-fortress.sShaaO/.local/share/df_linux/data/init/interface.txt -> /nix/store/9ry04bq9dqhj0rm4h2yyqdq82i5hasxg-dwarf-fortress-env-53.03/data/init/interface.txt
[nixpkgs] Linking: /build/dwarf-fortress.sShaaO/.local/share/df_linux/data/init/macros -> /nix/store/9ry04bq9dqhj0rm4h2yyqdq82i5hasxg-dwarf-fortress-env-53.03/data/init/macros
[nixpkgs] Linking: /build/dwarf-fortress.sShaaO/.local/share/df_linux/data/art -> /nix/store/9ry04bq9dqhj0rm4h2yyqdq82i5hasxg-dwarf-fortress-env-53.03/data/art
[nixpkgs] Linking: /build/dwarf-fortress.sShaaO/.local/share/df_linux/data/credits.txt -> /nix/store/9ry04bq9dqhj0rm4h2yyqdq82i5hasxg-dwarf-fortress-env-53.03/data/credits.txt
[nixpkgs] Linking: /build/dwarf-fortress.sShaaO/.local/share/df_linux/data/installed_mods -> /nix/store/9ry04bq9dqhj0rm4h2yyqdq82i5hasxg-dwarf-fortress-env-53.03/data/installed_mods
[nixpkgs] Linking: /build/dwarf-fortress.sShaaO/.local/share/df_linux/data/sound -> /nix/store/9ry04bq9dqhj0rm4h2yyqdq82i5hasxg-dwarf-fortress-env-53.03/data/sound
[nixpkgs] Linking: /build/dwarf-fortress.sShaaO/.local/share/df_linux/data/vanilla -> /nix/store/9ry04bq9dqhj0rm4h2yyqdq82i5hasxg-dwarf-fortress-env-53.03/data/vanilla
[nixpkgs] Removing: /build/dwarf-fortress.sShaaO/.local/share/df_linux/data/index
[nixpkgs] Removing: /build/dwarf-fortress.sShaaO/.local/share/df_linux/data/announcement
[nixpkgs] Removing: /build/dwarf-fortress.sShaaO/.local/share/df_linux/data/help
[nixpkgs] Removing: /build/dwarf-fortress.sShaaO/.local/share/df_linux/data/dipscript
[nixpkgs] Linking: /build/dwarf-fortress.sShaaO/.local/share/df_linux/dfhack -> /nix/store/9ry04bq9dqhj0rm4h2yyqdq82i5hasxg-dwarf-fortress-env-53.03/dfhack
[nixpkgs] Linking: /build/dwarf-fortress.sShaaO/.local/share/df_linux/dfhack-run -> /nix/store/9ry04bq9dqhj0rm4h2yyqdq82i5hasxg-dwarf-fortress-env-53.03/dfhack-run
[nixpkgs] Linking: /build/dwarf-fortress.sShaaO/.local/share/df_linux/.dfhackrc -> /nix/store/9ry04bq9dqhj0rm4h2yyqdq82i5hasxg-dwarf-fortress-env-53.03/.dfhackrc
[nixpkgs] Linking: /build/dwarf-fortress.sShaaO/.local/share/df_linux/libdfhooks.so -> /nix/store/9ry04bq9dqhj0rm4h2yyqdq82i5hasxg-dwarf-fortress-env-53.03/libdfhooks.so
[nixpkgs] Cleaning up: /build/dwarf-fortress.sShaaO/.local/share/df_linux/dfhack-config/default
[nixpkgs] Cleaning up: /build/dwarf-fortress.sShaaO/.local/share/df_linux/dfhack-config/init
[nixpkgs] Linking: /build/dwarf-fortress.sShaaO/.local/share/df_linux/hack/LICENSE.rst -> /nix/store/9ry04bq9dqhj0rm4h2yyqdq82i5hasxg-dwarf-fortress-env-53.03/hack/LICENSE.rst
[nixpkgs] Linking: /build/dwarf-fortress.sShaaO/.local/share/df_linux/hack/binpatch -> /nix/store/9ry04bq9dqhj0rm4h2yyqdq82i5hasxg-dwarf-fortress-env-53.03/hack/binpatch
[nixpkgs] Linking: /build/dwarf-fortress.sShaaO/.local/share/df_linux/hack/changelog.txt -> /nix/store/9ry04bq9dqhj0rm4h2yyqdq82i5hasxg-dwarf-fortress-env-53.03/hack/changelog.txt
[nixpkgs] Linking: /build/dwarf-fortress.sShaaO/.local/share/df_linux/hack/data -> /nix/store/9ry04bq9dqhj0rm4h2yyqdq82i5hasxg-dwarf-fortress-env-53.03/hack/data
[nixpkgs] Linking: /build/dwarf-fortress.sShaaO/.local/share/df_linux/hack/dfhack-run -> /nix/store/9ry04bq9dqhj0rm4h2yyqdq82i5hasxg-dwarf-fortress-env-53.03/hack/dfhack-run
[nixpkgs] Linking: /build/dwarf-fortress.sShaaO/.local/share/df_linux/hack/dfhack_setarch.txt -> /nix/store/9ry04bq9dqhj0rm4h2yyqdq82i5hasxg-dwarf-fortress-env-53.03/hack/dfhack_setarch.txt
[nixpkgs] Linking: /build/dwarf-fortress.sShaaO/.local/share/df_linux/hack/init -> /nix/store/9ry04bq9dqhj0rm4h2yyqdq82i5hasxg-dwarf-fortress-env-53.03/hack/init
[nixpkgs] Linking: /build/dwarf-fortress.sShaaO/.local/share/df_linux/hack/libdfhack-client.so -> /nix/store/9ry04bq9dqhj0rm4h2yyqdq82i5hasxg-dwarf-fortress-env-53.03/hack/libdfhack-client.so
[nixpkgs] Linking: /build/dwarf-fortress.sShaaO/.local/share/df_linux/hack/libdfhack.so -> /nix/store/9ry04bq9dqhj0rm4h2yyqdq82i5hasxg-dwarf-fortress-env-53.03/hack/libdfhack.so
[nixpkgs] Linking: /build/dwarf-fortress.sShaaO/.local/share/df_linux/hack/liblua53.so -> /nix/store/9ry04bq9dqhj0rm4h2yyqdq82i5hasxg-dwarf-fortress-env-53.03/hack/liblua53.so
[nixpkgs] Linking: /build/dwarf-fortress.sShaaO/.local/share/df_linux/hack/libprotobuf-lite.so -> /nix/store/9ry04bq9dqhj0rm4h2yyqdq82i5hasxg-dwarf-fortress-env-53.03/hack/libprotobuf-lite.so
[nixpkgs] Linking: /build/dwarf-fortress.sShaaO/.local/share/df_linux/hack/lua -> /nix/store/9ry04bq9dqhj0rm4h2yyqdq82i5hasxg-dwarf-fortress-env-53.03/hack/lua
[nixpkgs] Linking: /build/dwarf-fortress.sShaaO/.local/share/df_linux/hack/patches -> /nix/store/9ry04bq9dqhj0rm4h2yyqdq82i5hasxg-dwarf-fortress-env-53.03/hack/patches
[nixpkgs] Linking: /build/dwarf-fortress.sShaaO/.local/share/df_linux/hack/plugins -> /nix/store/9ry04bq9dqhj0rm4h2yyqdq82i5hasxg-dwarf-fortress-env-53.03/hack/plugins
[nixpkgs] Linking: /build/dwarf-fortress.sShaaO/.local/share/df_linux/hack/raw -> /nix/store/9ry04bq9dqhj0rm4h2yyqdq82i5hasxg-dwarf-fortress-env-53.03/hack/raw
[nixpkgs] Linking: /build/dwarf-fortress.sShaaO/.local/share/df_linux/hack/scripts -> /nix/store/9ry04bq9dqhj0rm4h2yyqdq82i5hasxg-dwarf-fortress-env-53.03/hack/scripts
[nixpkgs] Linking: /build/dwarf-fortress.sShaaO/.local/share/df_linux/hack/symbols.xml -> /nix/store/9ry04bq9dqhj0rm4h2yyqdq82i5hasxg-dwarf-fortress-env-53.03/hack/symbols.xml
[nixpkgs] Cleaning up: /build/dwarf-fortress.sShaaO/.local/share/df_linux/stonesense/*
[nixpkgs] Cleaning up: /build/dwarf-fortress.sShaaO/.local/share/df_linux/*.init
[nixpkgs] Cleaning up: /build/dwarf-fortress.sShaaO/.local/share/df_linux/*.init-example
[nixpkgs] Executing: /build/dwarf-fortress.sShaaO/.local/share/df_linux/dfhack
/nix/store/vr7zjq6ydgfman6l5wrrwwcfcl79cxz9-dfhack-53.03-r1/.dfhack-wrapped: line 63:   285 Segmentation fault         (core dumped) setarch "$setarch_arch" -R env LD_PRELOAD="${LD_PRELOAD:+$LD_PRELOAD:}$DF_PRELOAD" $TARGET "$@"
(B[m
expect: spawn id exp3 not open
    while executing
"expect "DFHack is ready. Have a nice day!""
    (file "/nix/store/9h03d42qxic8f278d9bipnxfrzqdxxcb-dfhack-test.exp" line 3)
```



### System metadata


 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.57, NixOS, 25.11 (Xantusia), 25.11pre892896.9da7f1cf7f8a-vuizvui`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/lukas/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/lukas/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/lukas/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/lukas/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/mzij1igh4inxwlb7p6slmaf531rxp0k5-lix-2.93.3/share`
 - channels(root): `"vuizvui"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/vuizvui/nixpkgs`

### Notify maintainers

cc @numinit @Baughn 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/463961
