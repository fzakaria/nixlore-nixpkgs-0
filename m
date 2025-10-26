From: "umbrageodotus" <umbrageodotus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ayugram-desktpo: build failure
Date: Sun, 26 Oct 2025 07:47:23 +0000
Message-ID: <455741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455741
X-GitHub-Login: umbrageodotus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Hey!

`ayugram-desktop` isn't building anymore.

Thanks,
Alex <3

### Steps to reproduce

...try to build it?

### Expected behaviour

Builds sucessfully and installs

### Screenshots

_No response_

### Relevant log output
```console
ayugram-desktop-unwrapped> -- Found Python3: /nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/bin/python3.13 (found version "3.13.8") found components: Interpreter
ayugram-desktop-unwrapped> -- Configuring done (45.7s)
ayugram-desktop-unwrapped> CMake Error at cmake/external/qt/CMakeLists.txt:13 (target_link_libraries):
ayugram-desktop-unwrapped>   The link interface of target "external_qt" contains:
ayugram-desktop-unwrapped>
ayugram-desktop-unwrapped>     Qt::CorePrivate
ayugram-desktop-unwrapped>
ayugram-desktop-unwrapped>   but the target was not found.  Possible reasons include:
ayugram-desktop-unwrapped>
ayugram-desktop-unwrapped>     * There is a typo in the target name.
ayugram-desktop-unwrapped>     * A find_package call is missing for an IMPORTED target.
ayugram-desktop-unwrapped>     * An ALIAS target is missing.
ayugram-desktop-unwrapped>
ayugram-desktop-unwrapped>
ayugram-desktop-unwrapped>
ayugram-desktop-unwrapped> -- Generating done (0.7s)
ayugram-desktop-unwrapped> CMake Warning:
ayugram-desktop-unwrapped>   Manually-specified variables were not used by the project:
ayugram-desktop-unwrapped>
ayugram-desktop-unwrapped>     CMAKE_EXPORT_NO_PACKAGE_REGISTRY
ayugram-desktop-unwrapped>     CMAKE_POLICY_DEFAULT_CMP0025
ayugram-desktop-unwrapped>     KDE_INSTALL_APPDIR
ayugram-desktop-unwrapped>     KDE_INSTALL_AUTOSTARTDIR
ayugram-desktop-unwrapped>     KDE_INSTALL_BINDIR
ayugram-desktop-unwrapped>     KDE_INSTALL_CMAKEPACKAGEDIR
ayugram-desktop-unwrapped>     KDE_INSTALL_CONFDIR
ayugram-desktop-unwrapped>     KDE_INSTALL_DATADIR
ayugram-desktop-unwrapped>     KDE_INSTALL_DATAROOTDIR
ayugram-desktop-unwrapped>     KDE_INSTALL_DBUSDIR
ayugram-desktop-unwrapped>     KDE_INSTALL_DBUSINTERFACEDIR
ayugram-desktop-unwrapped>     KDE_INSTALL_DBUSSERVICEDIR
ayugram-desktop-unwrapped>     KDE_INSTALL_DBUSSYSTEMSERVICEDIR
ayugram-desktop-unwrapped>     KDE_INSTALL_DESKTOPDIR
ayugram-desktop-unwrapped>     KDE_INSTALL_DOCBUNDLEDIR
ayugram-desktop-unwrapped>     KDE_INSTALL_EXECROOTDIR
ayugram-desktop-unwrapped>     KDE_INSTALL_ICONDIR
ayugram-desktop-unwrapped>     KDE_INSTALL_INCLUDEDIR
ayugram-desktop-unwrapped>     KDE_INSTALL_INFODIR
ayugram-desktop-unwrapped>     KDE_INSTALL_KAPPTEMPLATESDIR
ayugram-desktop-unwrapped>     KDE_INSTALL_KCFGDIR
ayugram-desktop-unwrapped>     KDE_INSTALL_KCONFUPDATEDIR
ayugram-desktop-unwrapped>     KDE_INSTALL_KFILETEMPLATESDIR
ayugram-desktop-unwrapped>     KDE_INSTALL_KNOTIFYRCDIR
ayugram-desktop-unwrapped>     KDE_INSTALL_KXMLGUIDIR
ayugram-desktop-unwrapped>     KDE_INSTALL_LIBDIR
ayugram-desktop-unwrapped>     KDE_INSTALL_LIBEXECDIR
ayugram-desktop-unwrapped>     KDE_INSTALL_LOCALEDIR
ayugram-desktop-unwrapped>     KDE_INSTALL_LOCALSTATEDIR
ayugram-desktop-unwrapped>     KDE_INSTALL_LOGGINGCATEGORIESDIR
ayugram-desktop-unwrapped>     KDE_INSTALL_MANDIR
ayugram-desktop-unwrapped>     KDE_INSTALL_METAINFODIR
ayugram-desktop-unwrapped>     KDE_INSTALL_MIMEDIR
ayugram-desktop-unwrapped>     KDE_INSTALL_PLUGINDIR
ayugram-desktop-unwrapped>     KDE_INSTALL_QCHDIR
ayugram-desktop-unwrapped>     KDE_INSTALL_QMLDIR
ayugram-desktop-unwrapped>     KDE_INSTALL_QTPLUGINDIR
ayugram-desktop-unwrapped>     KDE_INSTALL_QTQCHDIR
ayugram-desktop-unwrapped>     KDE_INSTALL_SBINDIR
ayugram-desktop-unwrapped>     KDE_INSTALL_SHAREDSTATEDIR
ayugram-desktop-unwrapped>     KDE_INSTALL_SOUNDDIR
ayugram-desktop-unwrapped>     KDE_INSTALL_SYSCONFDIR
ayugram-desktop-unwrapped>     KDE_INSTALL_SYSTEMDUNITDIR
ayugram-desktop-unwrapped>     KDE_INSTALL_SYSTEMDUSERUNITDIR
ayugram-desktop-unwrapped>     KDE_INSTALL_TEMPLATEDIR
ayugram-desktop-unwrapped>     KDE_INSTALL_WALLPAPERDIR
ayugram-desktop-unwrapped>     PROTOC_EXE
ayugram-desktop-unwrapped>     Protobuf_PROTOC_EXE
ayugram-desktop-unwrapped>     Protobuf_PROTOC_EXECUTABLE
ayugram-desktop-unwrapped>
ayugram-desktop-unwrapped>
ayugram-desktop-unwrapped> CMake Generate step failed.  Build files cannot be regenerated correctly.
error: Cannot build '/nix/store/ghw1xp4nl0h3b24p1p7z61784dfy68hn-ayugram-desktop-unwrapped-5.16.3.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/c44w8lb2ybyaifjqpvvpdz8rnr3fyvz9-ayugram-desktop-unwrapped-5.16.3
       Last 25 log lines:
       >     KDE_INSTALL_LOCALEDIR
       >     KDE_INSTALL_LOCALSTATEDIR
       >     KDE_INSTALL_LOGGINGCATEGORIESDIR
       >     KDE_INSTALL_MANDIR
       >     KDE_INSTALL_METAINFODIR
       >     KDE_INSTALL_MIMEDIR
       >     KDE_INSTALL_PLUGINDIR
       >     KDE_INSTALL_QCHDIR
       >     KDE_INSTALL_QMLDIR
       >     KDE_INSTALL_QTPLUGINDIR
       >     KDE_INSTALL_QTQCHDIR
       >     KDE_INSTALL_SBINDIR
       >     KDE_INSTALL_SHAREDSTATEDIR
       >     KDE_INSTALL_SOUNDDIR
       >     KDE_INSTALL_SYSCONFDIR
       >     KDE_INSTALL_SYSTEMDUNITDIR
       >     KDE_INSTALL_SYSTEMDUSERUNITDIR
       >     KDE_INSTALL_TEMPLATEDIR
       >     KDE_INSTALL_WALLPAPERDIR
       >     PROTOC_EXE
       >     Protobuf_PROTOC_EXE
       >     Protobuf_PROTOC_EXECUTABLE
       >
       >
       > CMake Generate step failed.  Build files cannot be regenerated correctly.
       For full logs, run:
         nix log /nix/store/ghw1xp4nl0h3b24p1p7z61784dfy68hn-ayugram-desktop-unwrapped-5.16.3.drv
error: Cannot build '/nix/store/2qrdqr8ai97sgnhkq18r8ggqa6f3fhl0-ayugram-desktop-5.16.3.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/a335vjqxnv2zlsbz4ya8ndnahl2cxr38-ayugram-desktop-5.16.3
error: Cannot build '/nix/store/p9ddlb9iixfxzkvbm6kf9n6a003xvx23-ayugram-desktop-5.16.3-fish-completions.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/bbpjwqykj67z2s2xgnkg34bllc47mayx-ayugram-desktop-5.16.3-fish-completions
error: Cannot build '/nix/store/p90xz4g2knhpvai4hpb7qhz0rlibfzqn-home-manager-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/rj2v59l9bdvsh9ca8dafh5mi7yw0zghs-home-manager-path
error: Cannot build '/nix/store/0b9cm71bi49xvrs2y1bcmxd8l7hclvbi-man-paths.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/izmp1p8d3hgi8cds21hrrpns6aabi7rg-man-paths
error: Cannot build '/nix/store/q00b8xjsqjvvndjh8lmrzdxnnvhkzjpp-home-manager-generation.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/vgls5g0bswd01p7hdcc6jxckk6s2qkd7-home-manager-generation
error: Cannot build '/nix/store/2a76f288q38lyfg96izfgy4b1zl6ara9-user-environment.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/wbz58px3vb7r71k9j45mzdpib308d7ml-user-environment
error: Cannot build '/nix/store/r0j3j2nrqcgnhq4b6gv6qsh0p7qcq7i1-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/8jg3r2lkxgp0y6imr5jgsv8klpxm99rl-etc
error: Cannot build '/nix/store/4swldgwyav2cr0wxasd7b2fs32lq3v91-nixos-system-nixie-25.11.20251022.01f116e.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/9zbr9a8pb2rfkj4gnjg1f0ivpd1qcsv7-nixos-system-nixie-25.11.20251022.01f116e
┏━ 9 Errors:
 ⋮
Error:
   0: Failed to build configuration
   1: Command exited with status Exited(1)

Location:
   src/commands.rs:693

  ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ BACKTRACE ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
                                 ⋮ 1 frame hidden ⋮
   2: nh::commands::Build::run::h4bbb0b7fc7a6cf7c
      at <unknown source file>:<unknown line>
   3: nh::nixos::<impl nh::interface::OsRebuildArgs>::rebuild::ha91ae75d63eb6ed3
      at <unknown source file>:<unknown line>
   4: nh::nixos::<impl nh::interface::OsArgs>::run::he4b990f0f1352ccb
      at <unknown source file>:<unknown line>
   5: nh::interface::NHCommand::run::hfcacd8446cf1b18a
      at <unknown source file>:<unknown line>
   6: nh::main::h5ce34bda33f7b319
      at <unknown source file>:<unknown line>
   7: std::sys::backtrace::__rust_begin_short_backtrace::h146ab0951e9ca434
      at <unknown source file>:<unknown line>
   8: main<unknown>
      at <unknown source file>:<unknown line>
   9: __libc_start_call_main<unknown>
      at <unknown source file>:<unknown line>
  10: __libc_start_main_alias_1<unknown>
      at <unknown source file>:<unknown line>
  11: _start<unknown>
      at <unknown source file>:<unknown line>
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.3-cachyos, NixOS, 25.11 (Xantusia), 25.11.20251015.544961d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/rcsmdj802sk3w9l8m0b0bvdy0jiw2wgr-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/455741
