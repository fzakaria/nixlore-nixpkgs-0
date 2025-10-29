From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ath9k-htc-blobless-firmware
Date: Wed, 29 Oct 2025 14:45:09 +0000
Message-ID: <456740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456740
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

- nix build nixpkgs#ath9k-htc-blobless-firmware

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://cache.nixos.org/log/hygcg13nsc3gzcxqhn4rlrvk7hnfiva7-ath9k-htc-blobless-firmware-1.4.0.drv

### Relevant log output
```console
-- Configuring incomplete, errors occurred!
make[1]: *** [Makefile:2: all] Error 1
make[1]: Leaving directory '/build/source/target_firmware'
make: *** [Makefile:135: firmware] Error 2
error: Cannot build '/nix/store/3vspppr86qhj7w3djhxkplj8a3wbmn8s-ath9k-htc-blobless-firmware-1.4.0.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/and87ra014lj0hk4dqdfc0xdfxjih83f-ath9k-htc-blobless-firmware-1.4.0
       Last 25 log lines:
       >     fi; \
       >   done; \
       > fi
       > make[4]: Leaving directory '/build/source/toolchain/build/gcc-4.7.4/xtensa-elf/libgcc'
       > make[3]: Leaving directory '/build/source/toolchain/build/gcc-4.7.4/xtensa-elf/libgcc'
       > make[2]: Leaving directory '/build/source/toolchain/build/gcc-4.7.4'
       > make[1]: Leaving directory '/build/source/toolchain/build/gcc-4.7.4'
       > touch /build/source/toolchain/build/gcc-4.7.4/.built
       > make -C target_firmware
       > make[1]: Entering directory '/build/source/target_firmware'
       > [ -d build ] || ./configure || { rm -rf build; false; }
       > CMake Error at CMakeLists.txt:3 (CMAKE_MINIMUM_REQUIRED):
       >   Compatibility with CMake < 3.5 has been removed from CMake.
       >
       >   Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
       >   to tell CMake that the project requires at least <min> but has been updated
       >   to work with policies introduced by <max> or earlier.
       >
       >   Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.
       >
       > 
       > -- Configuring incomplete, errors occurred!
       > make[1]: *** [Makefile:2: all] Error 1
       > make[1]: Leaving directory '/build/source/target_firmware'
       > make: *** [Makefile:135: firmware] Error 2
       For full logs, run:
         nix log /nix/store/3vspppr86qhj7w3djhxkplj8a3wbmn8s-ath9k-htc-blobless-firmware-1.4.0.drv
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.0-061800rc2-generic, Ubuntu, 26.04 (Resolute Raccoon), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/ijgb60x8cyqbsad3h4wify3byqghsr19-nixpkgs/nixpkgs`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/456740
