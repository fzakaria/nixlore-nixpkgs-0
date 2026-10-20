From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: qbittorrent
Date: Tue, 20 Oct 2026 20:22:30 +0000
Message-ID: <576535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576535
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

-

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/349593177

### Relevant log output

```console
/nix/var/nix/builds/nix-16557-3223784596/source/src/gui/log/loglistview.cpp:143:8: error: macro 'Q_OS_MAC' has been marked as deprecated: use Q_OS_MACOS for macOS or Q_OS_APPLE for all Apple platforms instead [-Werror,-Wdeprecated-pragma]
  143 | #ifdef Q_OS_MAC
      |        ^
/nix/store/m577z83p6w5l16q3rq8mnykwa02ii5lg-qtbase-6.12.0/lib/QtCore.framework/Headers/qsystemdetection.h:161:110: note: macro marked 'deprecated' here
  161 | #  pragma clang deprecated(Q_OS_MAC, "use Q_OS_MACOS for macOS or Q_OS_APPLE for all Apple platforms instead")
      |                                                                                                              ^
1 error generated.
make[2]: *** [src/gui/CMakeFiles/qbt_gui.dir/build.make:568: src/gui/CMakeFiles/qbt_gui.dir/log/loglistview.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
/nix/var/nix/builds/nix-16557-3223784596/source/src/gui/optionsdialog.cpp:448:8: error: macro 'Q_OS_MAC' has been marked as deprecated: use Q_OS_MACOS for macOS or Q_OS_APPLE for all Apple platforms instead [-Werror,-Wdeprecated-pragma]
  448 | #ifdef Q_OS_MAC
      |        ^
/nix/store/m577z83p6w5l16q3rq8mnykwa02ii5lg-qtbase-6.12.0/lib/QtCore.framework/Headers/qsystemdetection.h:161:110: note: macro marked 'deprecated' here
  161 | #  pragma clang deprecated(Q_OS_MAC, "use Q_OS_MACOS for macOS or Q_OS_APPLE for all Apple platforms instead")
      |                                                                                                              ^
1 error generated.
make[2]: *** [src/gui/CMakeFiles/qbt_gui.dir/build.make:610: src/gui/CMakeFiles/qbt_gui.dir/optionsdialog.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:478: src/gui/CMakeFiles/qbt_gui.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
```

### Additional context

_No response_

### System metadata

darwin

### Notify maintainers

@Anton-Latukha @kashw2

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/576535
