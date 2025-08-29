From: "SteamRex25" <SteamRex25@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Nvidia
Date: Fri, 29 Aug 2025 21:55:33 +0000
Message-ID: <438396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438396
X-GitHub-Login: SteamRex25
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Steps to reproduce

1. Install a fresh Copy of NixOS 25.05
2. Configure Nvidia Packages
3. attempt to rebuild and switch leading to nvidia package failing to build

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
nvidia/nv-bpmp.c:26:10: fatal error: os-interface.h: No such file or directory
   26 | #include "os-interface.h"
      |          ^~~~~~~~~~~~~~~~
compilation terminated.
nvidia/nv-dsi-parse-panel-props.c:26:10: fatal error: os-interface.h: No such file or directory
   26 | #include "os-interface.h"
      |          ^~~~~~~~~~~~~~~~
compilation terminated.
make[5]: *** [/nix/store/92qjlsml645jm4lla6kljd1k91c945da-linux-6.16.3-dev/lib/modules/6.16.3/source/scripts/Makefile.build:287: nvidia/nv-bpmp.o] Error 1
make[5]: *** Waiting for unfinished jobs....
make[5]: *** [/nix/store/92qjlsml645jm4lla6kljd1k91c945da-linux-6.16.3-dev/lib/modules/6.16.3/source/scripts/Makefile.build:287: nvidia/nv-dsi-parse-panel-props.o] Error 1
  CC [M]  nvidia/nv-acpi.o
nvidia/nv-gpio.c:26:10: fatal error: os-interface.h: No such file or directory
   26 | #include "os-interface.h"
      |          ^~~~~~~~~~~~~~~~
compilation terminated.
make[5]: *** [/nix/store/92qjlsml645jm4lla6kljd1k91c945da-linux-6.16.3-dev/lib/modules/6.16.3/source/scripts/Makefile.build:287: nvidia/nv-gpio.o] Error 1
nvidia/nv-platform-pm.c:26:10: fatal error: os-interface.h: No such file or directory
   26 | #include "os-interface.h"
      |          ^~~~~~~~~~~~~~~~
compilation terminated.
make[5]: *** [/nix/store/92qjlsml645jm4lla6kljd1k91c945da-linux-6.16.3-dev/lib/modules/6.16.3/source/scripts/Makefile.build:287: nvidia/nv-platform-pm.o] Error 1
nvidia/nv-imp.c:26:10: fatal error: os-interface.h: No such file or directory
   26 | #include "os-interface.h"
      |          ^~~~~~~~~~~~~~~~
compilation terminated.
nvidia/nv-ipc-soc.c:26:10: fatal error: os-interface.h: No such file or directory
   26 | #include "os-interface.h"
      |          ^~~~~~~~~~~~~~~~
compilation terminated.
make[5]: *** [/nix/store/92qjlsml645jm4lla6kljd1k91c945da-linux-6.16.3-dev/lib/modules/6.16.3/source/scripts/Makefile.build:287: nvidia/nv-imp.o] Error 1
make[5]: *** [/nix/store/92qjlsml645jm4lla6kljd1k91c945da-linux-6.16.3-dev/lib/modules/6.16.3/source/scripts/Makefile.build:287: nvidia/nv-ipc-soc.o] Error 1
nvidia/nv-acpi.c:26:10: fatal error: os-interface.h: No such file or directory
   26 | #include "os-interface.h"
      |          ^~~~~~~~~~~~~~~~
compilation terminated.
make[5]: *** [/nix/store/92qjlsml645jm4lla6kljd1k91c945da-linux-6.16.3-dev/lib/modules/6.16.3/source/scripts/Makefile.build:287: nvidia/nv-acpi.o] Error 1
nvidia/nv-nano-timer.c:30:10: fatal error: os-interface.h: No such file or directory
   30 | #include "os-interface.h"
      |          ^~~~~~~~~~~~~~~~
compilation terminated.
make[5]: *** [/nix/store/92qjlsml645jm4lla6kljd1k91c945da-linux-6.16.3-dev/lib/modules/6.16.3/source/scripts/Makefile.build:287: nvidia/nv-nano-timer.o] Error 1
nvidia/nv-platform.c:32:10: fatal error: nv-platform.h: No such file or directory
   32 | #include "nv-platform.h"
      |          ^~~~~~~~~~~~~~~
compilation terminated.
nvidia/nv.c:30:10: fatal error: nv-firmware.h: No such file or directory
   30 | #include "nv-firmware.h"
      |          ^~~~~~~~~~~~~~~
compilation terminated.
make[5]: *** [/nix/store/92qjlsml645jm4lla6kljd1k91c945da-linux-6.16.3-dev/lib/modules/6.16.3/source/scripts/Makefile.build:287: nvidia/nv-platform.o] Error 1
make[5]: *** [/nix/store/92qjlsml645jm4lla6kljd1k91c945da-linux-6.16.3-dev/lib/modules/6.16.3/source/scripts/Makefile.build:287: nvidia/nv.o] Error 1
nvidia/nv-dmabuf.c:24:10: fatal error: nv-dmabuf.h: No such file or directory
   24 | #include "nv-dmabuf.h"
      |          ^~~~~~~~~~~~~
compilation terminated.
make[5]: *** [/nix/store/92qjlsml645jm4lla6kljd1k91c945da-linux-6.16.3-dev/lib/modules/6.16.3/source/scripts/Makefile.build:287: nvidia/nv-dmabuf.o] Error 1
nvidia/nv-pci.c:25:10: fatal error: nv-pci-types.h: No such file or directory
   25 | #include "nv-pci-types.h"
      |          ^~~~~~~~~~~~~~~~
compilation terminated.
make[5]: *** [/nix/store/92qjlsml645jm4lla6kljd1k91c945da-linux-6.16.3-dev/lib/modules/6.16.3/source/scripts/Makefile.build:287: nvidia/nv-pci.o] Error 1
nvidia/nv-backlight.c:28:10: fatal error: os-interface.h: No such file or directory
   28 | #include "os-interface.h"
      |          ^~~~~~~~~~~~~~~~
compilation terminated.
make[5]: *** [/nix/store/92qjlsml645jm4lla6kljd1k91c945da-linux-6.16.3-dev/lib/modules/6.16.3/source/scripts/Makefile.build:287: nvidia/nv-backlight.o] Error 1
make[4]: *** [/nix/store/92qjlsml645jm4lla6kljd1k91c945da-linux-6.16.3-dev/lib/modules/6.16.3/source/Makefile:2003: .] Error 2
make[3]: *** [/nix/store/92qjlsml645jm4lla6kljd1k91c945da-linux-6.16.3-dev/lib/modules/6.16.3/source/Makefile:248: __sub-make] Error 2
make[3]: Leaving directory '/build/source/kernel-open'
make[2]: *** [Makefile:248: __sub-make] Error 2
make[2]: Leaving directory '/nix/store/92qjlsml645jm4lla6kljd1k91c945da-linux-6.16.3-dev/lib/modules/6.16.3/source'
make[1]: *** [Makefile:140: modules] Error 2
make[1]: Leaving directory '/build/source/kernel-open'
make: *** [Makefile:59: modules] Error 2
error: builder for '/nix/store/0nnpnmic0m620jq53hw5yw25780sfbfb-nvidia-open-6.16.3-575.51.02.drv' failed with exit code 2
error: 1 dependencies of derivation '/nix/store/dg2rqanw9qwahwdc9zs19xq185m1l5fq-linux-6.16.3-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rc0xwpw0ai5jhv7z4zlxyizpldb4zw06-nixos-system-nixos-25.05.808864.4e7667a90c16.drv' failed to build
```

### Additional context

this is a fresh install of NixOS on this hardware

### System metadata

nix-shell -p nix-info --run "nix-info -m" 
 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.3, NixOS, 25.05 (Warbler), 25.05.808864.4e7667a90c16`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/si31dmhgbrq3zkafw991v83r59hyhhgs-nixos-25.05.808864.4e7667a90c16/nixos`


### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/438396
