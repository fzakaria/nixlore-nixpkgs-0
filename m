From: "Gemefoll" <Gemefoll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: jellyfin
Date: Thu, 06 Aug 2026 18:00:32 +0000
Message-ID: <549946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549946
X-GitHub-Login: Gemefoll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

I was just running nix-rebuild

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
warning: Git tree '/home/gemefoll/gemenix' is dirty
building the system configuration...
warning: Git tree '/home/gemefoll/gemenix' is dirty
these 13 derivations will be built:
  /nix/store/6jxkgp8d6bwjizz4zggnr5a4nyllrxgn-frei0r-plugins-3.2.1.drv
  /nix/store/rda7mjblmal28awaj6p5cjpkvfgn92xx-jellyfin-ffmpeg-7.1.4-3.drv
  /nix/store/h33ldh3acxxzcv6zc7b53825b65r8l9k-jellyfin-10.11.11.drv
  /nix/store/0rci016b0dz0ki4lxh5v4mjxanjzi9py-unit-jellyfin.service.drv
  /nix/store/5a87xanyhkmwazmln6398z8dxsygxnvj-X-Restart-Triggers-dbus-broker.drv
  /nix/store/8qaha97v087sl3jm5f9zm4v9yyclgkgf-unit-dbus-broker.service.drv
  /nix/store/zby0i85nwdh79cd7fc2y3wxnrm7cz58n-unit-polkit.service.drv
  /nix/store/9yj5r3lkkzg666wdcsz8v5f0c64s2ymm-system-units.drv
  /nix/store/gpqy3izg2xx7nxdlxyxrapglqymnpdz2-unit-dbus-broker.service.drv
  /nix/store/zzaz3xy968p3zbkjrfs24hhaplpi8dfk-user-units.drv
  /nix/store/nvbjj48ciwbhpy32850aqfjg3n301jyg-etc.drv
  /nix/store/sz76jnzqs1r4zv22ky7bi8pv1q2zsxc8-activate.drv
  /nix/store/sfk7z6s27czflqqrqw1ybjm5czjaghhl-nixos-system-nixos-26.11.20260805.b7c2ada.drv
building '/nix/store/zby0i85nwdh79cd7fc2y3wxnrm7cz58n-unit-polkit.service.drv'...
building '/nix/store/5a87xanyhkmwazmln6398z8dxsygxnvj-X-Restart-Triggers-dbus-broker.drv'...
building '/nix/store/6jxkgp8d6bwjizz4zggnr5a4nyllrxgn-frei0r-plugins-3.2.1.drv'...
building '/nix/store/8qaha97v087sl3jm5f9zm4v9yyclgkgf-unit-dbus-broker.service.drv'...
building '/nix/store/gpqy3izg2xx7nxdlxyxrapglqymnpdz2-unit-dbus-broker.service.drv'...
building '/nix/store/zzaz3xy968p3zbkjrfs24hhaplpi8dfk-user-units.drv'...
error: Cannot build '/nix/store/6jxkgp8d6bwjizz4zggnr5a4nyllrxgn-frei0r-plugins-3.2.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/gnlxjj2pgypq4hdwy1g74phdzkxdi9aa-frei0r-plugins-3.2.1
       Last 25 log lines:
       > Running phase: configurePhase
       > cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/gnlxjj2pgypq4hdwy1g74phdzkxdi9aa-frei0r-plugins-3.2.1/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/gnlxjj2pgypq4hdwy1g74phdzkxdi9aa-frei0r-plugins-3.2.1/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/gnlxjj2pgypq4hdwy1g74phdzkxdi9aa-frei0r-plugins-3.2.1/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/gnlxjj2pgypq4hdwy1g74phdzkxdi9aa-frei0r-plugins-3.2.1/share/doc/frei0r -DCMAKE_INSTALL_INFODIR=/nix/store/gnlxjj2pgypq4hdwy1g74phdzkxdi9aa-frei0r-plugins-3.2.1/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/gnlxjj2pgypq4hdwy1g74phdzkxdi9aa-frei0r-plugins-3.2.1/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/gnlxjj2pgypq4hdwy1g74phdzkxdi9aa-frei0r-plugins-3.2.1/include -DCMAKE_INSTALL_SBINDIR=/nix/store/gnlxjj2pgypq4hdwy1g74phdzkxdi9aa-frei0r-plugins-3.2.1/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/gnlxjj2pgypq4hdwy1g74phdzkxdi9aa-frei0r-plugins-3.2.1/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/gnlxjj2pgypq4hdwy1g74phdzkxdi9aa-frei0r-plugins-3.2.1/lib -DCMAKE_STRIP=/nix/store/l5qkpzsr4gxvksh45b3nhxbkyr5cviar-gcc-wrapper-15.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/l5qkpzsr4gxvksh45b3nhxbkyr5cviar-gcc-wrapper-15.3.0/bin/ranlib -DCMAKE_AR=/nix/store/l5qkpzsr4gxvksh45b3nhxbkyr5cviar-gcc-wrapper-15.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/gnlxjj2pgypq4hdwy1g74phdzkxdi9aa-frei0r-plugins-3.2.1
       > -- The C compiler identification is GNU 15.3.0
       > -- The CXX compiler identification is GNU 15.3.0
       > -- Detecting C compiler ABI info
       > -- Detecting C compiler ABI info - done
       > -- Check for working C compiler: /nix/store/l5qkpzsr4gxvksh45b3nhxbkyr5cviar-gcc-wrapper-15.3.0/bin/gcc - skipped
       > -- Detecting C compile features
       > -- Detecting C compile features - done
       > -- Detecting CXX compiler ABI info
       > -- Detecting CXX compiler ABI info - done
       > -- Check for working CXX compiler: /nix/store/l5qkpzsr4gxvksh45b3nhxbkyr5cviar-gcc-wrapper-15.3.0/bin/g++ - skipped
       > -- Detecting CXX compile features
       > -- Detecting CXX compile features - done
       > CMake Error at /nix/store/jfdn7bk2k40afmmaqv85b8v043jrigm5-cmake-4.3.4/share/cmake-4.3/Modules/FindCUDAToolkit.cmake:911 (message):
       >   Could not find `nvcc` executable in any searched paths, please set
       >   CUDAToolkit_ROOT
       > Call Stack (most recent call first):
       >   /nix/store/jfdn7bk2k40afmmaqv85b8v043jrigm5-cmake-4.3.4/share/cmake-4.3/Modules/FindCUDAToolkit.cmake:962 (_CUDAToolkit_find_failure_message)
       >   /nix/store/153zwn96df5g76ahwl2pcn5hsi6xxgmg-opencv-4.13.0/lib/cmake/opencv4/OpenCVConfig.cmake:86 (find_package)
       >   /nix/store/153zwn96df5g76ahwl2pcn5hsi6xxgmg-opencv-4.13.0/lib/cmake/opencv4/OpenCVConfig.cmake:108 (find_host_package)
       >   CMakeLists.txt:27 (find_package)
       >
       > 
       > -- Configuring incomplete, errors occurred!
       For full logs, run:
         nix log /nix/store/6jxkgp8d6bwjizz4zggnr5a4nyllrxgn-frei0r-plugins-3.2.1.drv
error: Cannot build '/nix/store/rda7mjblmal28awaj6p5cjpkvfgn92xx-jellyfin-ffmpeg-7.1.4-3.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/0xyi2ssfbfnn0ndzshg0dy91z5nkqdkr-jellyfin-ffmpeg-7.1.4-3-dev
         /nix/store/7fn5r8qjrzf75ywwy9awck5n78r96292-jellyfin-ffmpeg-7.1.4-3-doc
         /nix/store/crvhadgnk606y7znqpyhkqv51zdwq4rf-jellyfin-ffmpeg-7.1.4-3-lib
         /nix/store/icg5fgywl6kxwpg145rhl3ywac9vjl14-jellyfin-ffmpeg-7.1.4-3-bin
         /nix/store/izc25v5fjad3pg2fiagmpjkxhzn040by-jellyfin-ffmpeg-7.1.4-3
         /nix/store/kh3kb1ghhb9x7v70lma1c5jhqixnipp8-jellyfin-ffmpeg-7.1.4-3-data
         /nix/store/xzxhvb1sw2gacxdixkj07chlipnb93ah-jellyfin-ffmpeg-7.1.4-3-man
error: Cannot build '/nix/store/h33ldh3acxxzcv6zc7b53825b65r8l9k-jellyfin-10.11.11.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/1g7apcmv18pg6jyqsphd1kiqzn7xpr8a-jellyfin-10.11.11
error: Cannot build '/nix/store/0rci016b0dz0ki4lxh5v4mjxanjzi9py-unit-jellyfin.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/h9k4s87g3gw0i8iyn7sw6r67aphiml9d-unit-jellyfin.service
error: Cannot build '/nix/store/9yj5r3lkkzg666wdcsz8v5f0c64s2ymm-system-units.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/sc43w7s9qx6vd8mbg7k2mgqw43lcpyk4-system-units
error: Cannot build '/nix/store/nvbjj48ciwbhpy32850aqfjg3n301jyg-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/jp4ir9hdsjz2404cfmxp7l3pcibi5va8-etc
error: Cannot build '/nix/store/sfk7z6s27czflqqrqw1ybjm5czjaghhl-nixos-system-nixos-26.11.20260805.b7c2ada.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/9f2qf0vsnsp8hnn0473n6habpcqxf681-nixos-system-nixos-26.11.20260805.b7c2ada
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/home/gemefoll/gemenix/#nixosConfigurations."gemenix".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.6, NixOS, 26.11 (Zokor), 26.11.20260804.e72e4f2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/ysmvzxkvfyzjix8llqsvjiwnhfl5kpyf-source`

### Notify maintainers

@nyanloutre @minijackson @purcell @jojosch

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
GitHub: https://github.com/NixOS/nixpkgs/issues/549946
