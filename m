From: "dprin" <dprin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: discord-screenaudio
Date: Sat, 29 Nov 2025 16:50:22 +0000
Message-ID: <466313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466313
X-GitHub-Login: dprin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Beta (25.11)

### Steps to reproduce

I cloned `nixpkgs` repo and tried to build with `nix-build -A discord-screenaudio` and it failed.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/314823480

### Relevant log output
```console
Running phase: qtPreHook
@nix { "action": "setPhase", "phase": "qtPreHook" }
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/nqhwmg3yr9hpl9a765isxnyyfah19rr0-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/3iz8f9hjljnd31j0v01c7gy0m1xgdf44-discord-screenaudio-1.10.1/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/3iz8f9hjljnd31j0v01c7gy0m1xgdf44-discord-screenaudio-1.10.1/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/3iz8f9hjljnd31j0v01c7gy0m1xgdf44-discord-screenaudio-1.10.1/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/3iz8f9hjljnd31j0v01c7gy0m1xgdf44-discord-screenaudio-1.10.1/share/doc/discord-screenaudio -DCMAKE_INSTALL_INFODIR=/nix/store/3iz8f9hjljnd31j0v01c7gy0m1xgdf44-discord-screenaudio-1.10.1/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/3iz8f9hjljnd31j0v01c7gy0m1xgdf44-discord-screenaudio-1.10.1/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/3iz8f9hjljnd31j0v01c7gy0m1xgdf44-discord-screenaudio-1.10.1/include -DCMAKE_INSTALL_SBINDIR=/nix/store/3iz8f9hjljnd31j0v01c7gy0m1xgdf44-discord-screenaudio-1.10.1/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/3iz8f9hjljnd31j0v01c7gy0m1xgdf44-discord-screenaudio-1.10.1/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/3iz8f9hjljnd31j0v01c7gy0m1xgdf44-discord-screenaudio-1.10.1/lib -DCMAKE_STRIP=/nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/3iz8f9hjljnd31j0v01c7gy0m1xgdf44-discord-screenaudio-1.10.1 -DKDE_INSTALL_EXECROOTDIR=/nix/store/3iz8f9hjljnd31j0v01c7gy0m1xgdf44-discord-screenaudio-1.10.1 -DKDE_INSTALL_BINDIR=/nix/store/3iz8f9hjljnd31j0v01c7gy0m1xgdf44-discord-screenaudio-1.10.1/bin -DKDE_INSTALL_SBINDIR=/nix/store/3iz8f9hjljnd31j0v01c7gy0m1xgdf44-discord-screenaudio-1.10.1/sbin -DKDE_INSTALL_LIBDIR=/nix/store/3iz8f9hjljnd31j0v01c7gy0m1xgdf44-discord-screenaudio-1.10.1/lib -DKDE_INSTALL_LIBEXECDIR=/nix/store/3iz8f9hjljnd31j0v01c7gy0m1xgdf44-discord-screenaudio-1.10.1/libexec -DKDE_INSTALL_CMAKEPACKAGEDIR=/nix/store/3iz8f9hjljnd31j0v01c7gy0m1xgdf44-discord-screenaudio-1.10.1/lib/cmake -DKDE_INSTALL_QTPLUGINDIR=/nix/store/3iz8f9hjljnd31j0v01c7gy0m1xgdf44-discord-screenaudio-1.10.1/lib/qt-6/plugins -DKDE_INSTALL_PLUGINDIR=/nix/store/3iz8f9hjljnd31j0v01c7gy0m1xgdf44-discord-screenaudio-1.10.1/lib/qt-6/plugins -DKDE_INSTALL_QMLDIR=/nix/store/3iz8f9hjljnd31j0v01c7gy0m1xgdf44-discord-screenaudio-1.10.1/lib/qt-6/qml -DKDE_INSTALL_INCLUDEDIR=/nix/store/3iz8f9hjljnd31j0v01c7gy0m1xgdf44-discord-screenaudio-1.10.1/include -DKDE_INSTALL_LOCALSTATEDIR=/var -DKDE_INSTALL_SHAREDSTATEDIR=/com -DKDE_INSTALL_DATAROOTDIR=/nix/store/3iz8f9hjljnd31j0v01c7gy0m1xgdf44-discord-screenaudio-1.10.1/share -DKDE_INSTALL_DATADIR=/nix/store/3iz8f9hjljnd31j0v01c7gy0m1xgdf44-discord-screenaudio-1.10.1/share -DKDE_INSTALL_DOCBUNDLEDIR=/nix/store/3iz8f9hjljnd31j0v01c7gy0m1xgdf44-discord-screenaudio-1.10.1/share/doc/HTML -DKDE_INSTALL_KCFGDIR=/nix/store/3iz8f9hjljnd31j0v01c7gy0m1xgdf44-discord-screenaudio-1.10.1/share/config.kcfg -DKDE_INSTALL_KCONFUPDATEDIR=/nix/store/3iz8f9hjljnd31j0v01c7gy0m1xgdf44-discord-screenaudio-1.10.1/share/kconf_update -DKDE_INSTALL_KAPPTEMPLATESDIR=/nix/store/3iz8f9hjljnd31j0v01c7gy0m1xgdf44-discord-screenaudio-1.10.1/share/kdevappwizard/templates -DKDE_INSTALL_KFILETEMPLATESDIR=/nix/store/3iz8f9hjljnd31j0v01c7gy0m1xgdf44-discord-screenaudio-1.10.1/share/kdevfiletemplates/templates -DKDE_INSTALL_KXMLGUIDIR=/nix/store/3iz8f9hjljnd31j0v01c7gy0m1xgdf44-discord-screenaudio-1.10.1/share/kxmlgui5 -DKDE_INSTALL_KNOTIFYRCDIR=/nix/store/3iz8f9hjljnd31j0v01c7gy0m1xgdf44-discord-screenaudio-1.10.1/share/knotifications6 -DKDE_INSTALL_ICONDIR=/nix/store/3iz8f9hjljnd31j0v01c7gy0m1xgdf44-discord-screenaudio-1.10.1/share/icons -DKDE_INSTALL_LOCALEDIR=/nix/store/3iz8f9hjljnd31j0v01c7gy0m1xgdf44-discord-screenaudio-1.10.1/share/locale -DKDE_INSTALL_SOUNDDIR=/nix/store/3iz8f9hjljnd31j0v01c7gy0m1xgdf44-discord-screenaudio-1.10.1/share/sounds -DKDE_INSTALL_TEMPLATEDIR=/nix/store/3iz8f9hjljnd31j0v01c7gy0m1xgdf44-discord-screenaudio-1.10.1/share/templates -DKDE_INSTALL_WALLPAPERDIR=/nix/store/3iz8f9hjljnd31j0v01c7gy0m1xgdf44-discord-screenaudio-1.10.1/share/wallpapers -DKDE_INSTALL_APPDIR=/nix/store/3iz8f9hjljnd31j0v01c7gy0m1xgdf44-discord-screenaudio-1.10.1/share/applications -DKDE_INSTALL_DESKTOPDIR=/nix/store/3iz8f9hjljnd31j0v01c7gy0m1xgdf44-discord-screenaudio-1.10.1/share/desktop-directories -DKDE_INSTALL_MIMEDIR=/nix/store/3iz8f9hjljnd31j0v01c7gy0m1xgdf44-discord-screenaudio-1.10.1/share/mime/packages -DKDE_INSTALL_METAINFODIR=/nix/store/3iz8f9hjljnd31j0v01c7gy0m1xgdf44-discord-screenaudio-1.10.1/share/metainfo -DKDE_INSTALL_QTQCHDIR=/nix/store/3iz8f9hjljnd31j0v01c7gy0m1xgdf44-discord-screenaudio-1.10.1/share/doc/qch -DKDE_INSTALL_QCHDIR=/nix/store/3iz8f9hjljnd31j0v01c7gy0m1xgdf44-discord-screenaudio-1.10.1/share/doc/qch -DKDE_INSTALL_MANDIR=/nix/store/3iz8f9hjljnd31j0v01c7gy0m1xgdf44-discord-screenaudio-1.10.1/share/man -DKDE_INSTALL_INFODIR=/nix/store/3iz8f9hjljnd31j0v01c7gy0m1xgdf44-discord-screenaudio-1.10.1/share/info -DKDE_INSTALL_DBUSDIR=/nix/store/3iz8f9hjljnd31j0v01c7gy0m1xgdf44-discord-screenaudio-1.10.1/share/dbus-1 -DKDE_INSTALL_DBUSINTERFACEDIR=/nix/store/3iz8f9hjljnd31j0v01c7gy0m1xgdf44-discord-screenaudio-1.10.1/share/dbus-1/interfaces -DKDE_INSTALL_DBUSSERVICEDIR=/nix/store/3iz8f9hjljnd31j0v01c7gy0m1xgdf44-discord-screenaudio-1.10.1/share/dbus-1/services -DKDE_INSTALL_DBUSSYSTEMSERVICEDIR=/nix/store/3iz8f9hjljnd31j0v01c7gy0m1xgdf44-discord-screenaudio-1.10.1/share/dbus-1/system-services -DKDE_INSTALL_SYSCONFDIR=/nix/store/3iz8f9hjljnd31j0v01c7gy0m1xgdf44-discord-screenaudio-1.10.1/etc -DKDE_INSTALL_CONFDIR=/nix/store/3iz8f9hjljnd31j0v01c7gy0m1xgdf44-discord-screenaudio-1.10.1/etc/xdg -DKDE_INSTALL_AUTOSTARTDIR=/nix/store/3iz8f9hjljnd31j0v01c7gy0m1xgdf44-discord-screenaudio-1.10.1/etc/xdg/autostart -DKDE_INSTALL_LOGGINGCATEGORIESDIR=/nix/store/3iz8f9hjljnd31j0v01c7gy0m1xgdf44-discord-screenaudio-1.10.1/share/qlogging-categories6 -DKDE_INSTALL_SYSTEMDUNITDIR=/nix/store/3iz8f9hjljnd31j0v01c7gy0m1xgdf44-discord-screenaudio-1.10.1/lib/systemd -DKDE_INSTALL_SYSTEMDUSERUNITDIR=/nix/store/3iz8f9hjljnd31j0v01c7gy0m1xgdf44-discord-screenaudio-1.10.1/share/systemd/user -DPROTOC_EXE=/nix/store/8lql16s1xfd5rmi73aa80ivkg09py9n5-protobuf-32.1/bin/protoc -DProtobuf_PROTOC_EXE=/nix/store/8lql16s1xfd5rmi73aa80ivkg09py9n5-protobuf-32.1/bin/protoc -DProtobuf_PROTOC_EXECUTABLE=/nix/store/8lql16s1xfd5rmi73aa80ivkg09py9n5-protobuf-32.1/bin/protoc
CMake Deprecation Warning at CMakeLists.txt:5 (cmake_minimum_required):
  Compatibility with CMake < 3.10 will be removed from a future version of
  CMake.

  Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
  to tell CMake that the project requires at least <min> but has been updated
  to work with policies introduced by <max> or earlier.


-- The C compiler identification is GNU 14.3.0
-- The CXX compiler identification is GNU 14.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Found version.txt with 1.10.1
-- Could NOT find Git (missing: GIT_EXECUTABLE)
-- Found no annotated tags.
-- DISCORD_SCEENAUDIO_VERSION: 1.10.1
-- DISCORD_SCEENAUDIO_VERSION_NCOMMITS: 0
-- DISCORD_SCEENAUDIO_VERSION_GIT_REV: 0
-- DISCORD_SCEENAUDIO_VERSION_IS_DIRTY: FALSE
-- DISCORD_SCEENAUDIO_VERSION_COMMIT_TIMESTAMP: 0
-- DISCORD_SCEENAUDIO_VERSION_SUFFIX:
-- DISCORD_SCEENAUDIO_VERSION_FULL: 1.10.1
-- Performing Test HAVE_STDATOMIC
-- Performing Test HAVE_STDATOMIC - Success
-- Found OpenGL: /nix/store/mm4v6w3wj8wi5qc6rwdrb2rkqs08whp9-libglvnd-1.7.0/lib/libOpenGL.so
-- Found Cups: /nix/store/yp9c76fj59a9lcn4afp4rylrhjzqk129-cups-2.4.14-lib/lib/libcups.so (found version "2.4.14")
-- Using Qt6
CMake Error at submodules/rohrkabel/CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake < 3.5 has been removed from CMake.

  Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
  to tell CMake that the project requires at least <min> but has been updated
  to work with policies introduced by <max> or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.


-- Configuring incomplete, errors occurred!
```
### Additional context

Upstream is archived, tried patching it but the submoduie is locked to a 3 year old commit, which has too low of a minimum cmake version as well.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.57, NixOS, 25.11 (Xantusia), 25.11.20251112.c5ae371`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"home-manager-24.11.tar.gz, nixos"`
 - nixpkgs: `/nix/store/j3via0ycp854w45ql1rq6z5ibd1wdp7w-nixpkgs-24.11/nixpkgs`

### Notify maintainers

@huantianad
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/466313
