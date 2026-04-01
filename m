From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sparrow: add updateScript and 2.4.0 -> 2.4.2
Date: Wed, 01 Apr 2026 10:47:49 +0000
Message-ID: <505638.c4169192762@nixpkgs.nixlore.dev>
In-Reply-To: <505638@nixpkgs.nixlore.dev>
References: <505638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505638#issuecomment-4169192762
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 505638 --pkgs=pkgsCross.aarch64-multiplatform --package sparrow`
Commit: `e7518849995899c045852dcc387f9a69f225de47`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- pkgsCross.aarch64-multiplatform.sparrow

  logs
```bash
$ nix log /nix/store/20ln9mjh6dyh2yygpr62l4ir21m66cqw-sparrow-modules-2.4.2.drv
```
```log
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/v9ilqw2py8l5wvjhlzh1li04k0qqz4vq-sparrowwallet-2.4.2-aarch64.tar.gz
source root is Sparrow
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
/build/Sparrow/modules /build/Sparrow
/build/Sparrow
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2
shrinking /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/com.fazecast.jSerialComm/Linux/armv5/libjSerialComm.so
shrinking /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/com.fazecast.jSerialComm/Linux/armv6hf/libjSerialComm.so
shrinking /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/com.fazecast.jSerialComm/Linux/armv7hf/libjSerialComm.so
shrinking /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/com.fazecast.jSerialComm/Linux/armv8_32/libjSerialComm.so
shrinking /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/com.fazecast.jSerialComm/Linux/armv8_64/libjSerialComm.so
shrinking /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/com.fazecast.jSerialComm/Linux/ppc64le/libjSerialComm.so
shrinking /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/com.fazecast.jSerialComm/Linux/x86/libjSerialComm.so
shrinking /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/com.fazecast.jSerialComm/Linux/x86_64/libjSerialComm.so
shrinking /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/com.sparrowwallet.drongo/native/linux/aarch64/libsecp256k1.so
shrinking /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/com.sparrowwallet.drongo/native/linux/x64/libsecp256k1.so
shrinking /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/com.sparrowwallet.merged.module/com/sun/jna/linux-aarch64/libjnidispatch.so
shrinking /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/com.sparrowwallet.merged.module/com/sun/jna/linux-loongarch64/libjnidispatch.so
shrinking /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/com.sparrowwallet.merged.module/com/sun/jna/linux-riscv64/libjnidispatch.so
shrinking /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/com.sparrowwallet.merged.module/com/sun/jna/linux-x86-64/libjnidispatch.so
shrinking /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/com.sparrowwallet.merged.module/linux-aarch64/libargon2.so
shrinking /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/com.sparrowwallet.merged.module/linux-x86-64/libargon2.so
shrinking /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/com.sparrowwallet.sparrow/native/linux/aarch64/libbwt_jni.so
shrinking /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/io.github.doblon8.jzbar/native/linux/aarch64/libzbar.so
shrinking /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/io.github.doblon8.jzbar/native/linux/x64/libzbar.so
shrinking /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/openpnp.capture.java/linux-aarch64/libopenpnp-capture.so
shrinking /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/openpnp.capture.java/linux-x86-64/libopenpnp-capture.so
shrinking /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/org.hid4java/linux-aarch64/libhidapi-libusb.so
shrinking /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/org.hid4java/linux-aarch64/libhidapi.so
shrinking /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/org.hid4java/linux-amd64/libhidapi-libusb.so
shrinking /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/org.hid4java/linux-amd64/libhidapi.so
shrinking /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/org.hid4java/linux-arm/libhidapi-libusb.so
shrinking /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/org.hid4java/linux-arm/libhidapi.so
shrinking /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/org.hid4java/linux-armel/libhidapi-libusb.so
shrinking /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/org.hid4java/linux-armel/libhidapi.so
shrinking /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/org.hid4java/linux-riscv64/libhidapi-libusb.so
shrinking /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/org.hid4java/linux-riscv64/libhidapi.so
shrinking /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/org.hid4java/linux-x86-64/libhidapi-libusb.so
shrinking /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/org.hid4java/linux-x86-64/libhidapi.so
shrinking /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/org.hid4java/linux-x86/libhidapi-libusb.so
shrinking /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/org.hid4java/linux-x86/libhidapi.so
shrinking /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/org.usb4java/org/usb4java/linux-aarch64/libusb4java.so
shrinking /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/org.usb4java/org/usb4java/linux-x86-64/libusb4java.so
checking for references to /build/ in /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2...
patching script interpreter paths in /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2
automatically fixing dependencies for ELF files
{'add_existing': True,
 'append_rpaths': [],
 'extra_args': [],
 'ignore_missing': [],
 'keep_libc': False,
 'libs': [],
 'paths': [PosixPath('/nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2')],
 'preserve_origin': False,
 'recursive': True,
 'runtime_dependencies': [],
 'structured_logs': False}
searching for dependencies of /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/org.usb4java/org/usb4java/linux-aarch64/libusb4java.so
skipping /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/org.usb4java/org/usb4java/linux-x86-64/libusb4java.so because its architecture (x64) differs from target (AArch64)
searching for dependencies of /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/org.hid4java/linux-aarch64/libhidapi-libusb.so
    libusb-1.0.so.0 -> not found!
searching for dependencies of /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/org.hid4java/linux-aarch64/libhidapi.so
    libudev.so.1 -> not found!
skipping /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/org.hid4java/linux-amd64/libhidapi-libusb.so because its architecture (x64) differs from target (AArch64)
skipping /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/org.hid4java/linux-amd64/libhidapi.so because its architecture (x64) differs from target (AArch64)
skipping /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/org.hid4java/linux-arm/libhidapi-libusb.so because its architecture (ARM) differs from target (AArch64)
skipping /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/org.hid4java/linux-arm/libhidapi.so because its architecture (ARM) differs from target (AArch64)
skipping /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/org.hid4java/linux-armel/libhidapi-libusb.so because its architecture (ARM) differs from target (AArch64)
skipping /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/org.hid4java/linux-armel/libhidapi.so because its architecture (ARM) differs from target (AArch64)
skipping /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/org.hid4java/linux-riscv64/libhidapi-libusb.so because its architecture (RISC-V) differs from target (AArch64)
skipping /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/org.hid4java/linux-riscv64/libhidapi.so because its architecture (RISC-V) differs from target (AArch64)
skipping /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/org.hid4java/linux-x86-64/libhidapi-libusb.so because its architecture (x64) differs from target (AArch64)
skipping /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/org.hid4java/linux-x86-64/libhidapi.so because its architecture (x64) differs from target (AArch64)
skipping /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/org.hid4java/linux-x86/libhidapi-libusb.so because its architecture (x64) differs from target (AArch64)
skipping /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/org.hid4java/linux-x86/libhidapi.so because its architecture (x64) differs from target (AArch64)
searching for dependencies of /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/openpnp.capture.java/linux-aarch64/libopenpnp-capture.so
    libstdc++.so.6 -> not found!
    libgcc_s.so.1 -> not found!
skipping /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/openpnp.capture.java/linux-x86-64/libopenpnp-capture.so because its architecture (x64) differs from target (AArch64)
searching for dependencies of /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/io.github.doblon8.jzbar/native/linux/aarch64/libzbar.so
skipping /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/io.github.doblon8.jzbar/native/linux/x64/libzbar.so because its architecture (x64) differs from target (AArch64)
searching for dependencies of /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/com.sparrowwallet.sparrow/native/linux/aarch64/libbwt_jni.so
    libgcc_s.so.1 -> not found!
searching for dependencies of /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/com.sparrowwallet.merged.module/linux-aarch64/libargon2.so
skipping /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/com.sparrowwallet.merged.module/linux-x86-64/libargon2.so because its architecture (x64) differs from target (AArch64)
searching for dependencies of /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/com.sparrowwallet.merged.module/com/sun/jna/linux-aarch64/libjnidispatch.so
skipping /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/com.sparrowwallet.merged.module/com/sun/jna/linux-loongarch64/libjnidispatch.so because its architecture (LoongArch) differs from target (AArch64)
skipping /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/com.sparrowwallet.merged.module/com/sun/jna/linux-riscv64/libjnidispatch.so because its architecture (RISC-V) differs from target (AArch64)
skipping /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/com.sparrowwallet.merged.module/com/sun/jna/linux-x86-64/libjnidispatch.so because its architecture (x64) differs from target (AArch64)
searching for dependencies of /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/com.sparrowwallet.drongo/native/linux/aarch64/libsecp256k1.so
skipping /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/com.sparrowwallet.drongo/native/linux/x64/libsecp256k1.so because its architecture (x64) differs from target (AArch64)
skipping /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/com.fazecast.jSerialComm/Linux/armv5/libjSerialComm.so because its architecture (ARM) differs from target (AArch64)
skipping /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/com.fazecast.jSerialComm/Linux/armv6hf/libjSerialComm.so because its architecture (ARM) differs from target (AArch64)
skipping /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/com.fazecast.jSerialComm/Linux/armv7hf/libjSerialComm.so because its architecture (ARM) differs from target (AArch64)
skipping /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/com.fazecast.jSerialComm/Linux/armv8_32/libjSerialComm.so because its architecture (ARM) differs from target (AArch64)
searching for dependencies of /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/com.fazecast.jSerialComm/Linux/armv8_64/libjSerialComm.so
skipping /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/com.fazecast.jSerialComm/Linux/ppc64le/libjSerialComm.so because its architecture (64-bit PowerPC) differs from target (AArch64)
skipping /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/com.fazecast.jSerialComm/Linux/x86/libjSerialComm.so because its architecture (x86) differs from target (AArch64)
skipping /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/com.fazecast.jSerialComm/Linux/x86_64/libjSerialComm.so because its architecture (x64) differs from target (AArch64)
auto-patchelf: 5 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libusb-1.0.so.0 wanted by /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/org.hid4java/linux-aarch64/libhidapi-libusb.so
error: auto-patchelf could not satisfy dependency libudev.so.1 wanted by /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/org.hid4java/linux-aarch64/libhidapi.so
error: auto-patchelf could not satisfy dependency libstdc++.so.6 wanted by /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/openpnp.capture.java/linux-aarch64/libopenpnp-capture.so
error: auto-patchelf could not satisfy dependency libgcc_s.so.1 wanted by /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/openpnp.capture.java/linux-aarch64/libopenpnp-capture.so
error: auto-patchelf could not satisfy dependency libgcc_s.so.1 wanted by /nix/store/mfppdi1kn2lvz2fhkbmcrm74a2gbhnr4-sparrow-modules-2.4.2/modules/com.sparrowwallet.sparrow/native/linux/aarch64/libbwt_jni.so
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
```
