From: "tuxflo" <tuxflo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mongodb-compass: Not able to run since latest update
Date: Wed, 19 Aug 2026 22:08:33 +0000
Message-ID: <554488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554488
X-GitHub-Login: tuxflo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Looks like the latest version of mongodb-compass is broken.

### Steps to reproduce

1. run `nix-shell -p mongodb-compass`
-> error appears

### Expected behaviour

the mongodb-compass UI is shown

### Screenshots

_No response_

### Relevant log output

```console
nix-shell -p mongodb-compass
this derivation will be built:
  /nix/store/09wn2lakhhgr8x1j8jyvw0fagd3w42r9-mongodb-compass-1.49.7.drv
building '/nix/store/09wn2lakhhgr8x1j8jyvw0fagd3w42r9-mongodb-compass-1.49.7.drv'...
Manipulating file: /nix/store/1862jghxakfkchghr3g8gnfsm8bdb2pl-mongodb-compass-1.49.7/lib/mongodb-compass/libffmpeg.so
patchelf: cannot find section '.interp'. The input file is most likely statically linked
Manipulating file: /nix/store/1862jghxakfkchghr3g8gnfsm8bdb2pl-mongodb-compass-1.49.7/lib/mongodb-compass/libvulkan.so.1
patchelf: cannot find section '.interp'. The input file is most likely statically linked
Manipulating file: /nix/store/1862jghxakfkchghr3g8gnfsm8bdb2pl-mongodb-compass-1.49.7/lib/mongodb-compass/libvk_swiftshader.so
patchelf: cannot find section '.interp'. The input file is most likely statically linked
Manipulating file: /nix/store/1862jghxakfkchghr3g8gnfsm8bdb2pl-mongodb-compass-1.49.7/lib/mongodb-compass/chrome_crashpad_handler
Manipulating file: /nix/store/1862jghxakfkchghr3g8gnfsm8bdb2pl-mongodb-compass-1.49.7/lib/mongodb-compass/chrome-sandbox
Manipulating file: /nix/store/1862jghxakfkchghr3g8gnfsm8bdb2pl-mongodb-compass-1.49.7/lib/mongodb-compass/resources/app.asar.unpacked/build/assets/mongo_crypt_v1.a506b1b09a79dcd0fc25.so
patchelf: cannot find section '.interp'. The input file is most likely statically linked
Manipulating file: /nix/store/1862jghxakfkchghr3g8gnfsm8bdb2pl-mongodb-compass-1.49.7/lib/mongodb-compass/resources/app.asar.unpacked/node_modules/mongodb-client-encryption/build/Release/mongocrypt.node
patchelf: cannot find section '.interp'. The input file is most likely statically linked
Manipulating file: /nix/store/1862jghxakfkchghr3g8gnfsm8bdb2pl-mongodb-compass-1.49.7/lib/mongodb-compass/resources/app.asar.unpacked/node_modules/os-dns-native/bin/linux-x64-136/os-dns-native.node
patchelf: cannot find section '.interp'. The input file is most likely statically linked
Manipulating file: /nix/store/1862jghxakfkchghr3g8gnfsm8bdb2pl-mongodb-compass-1.49.7/lib/mongodb-compass/resources/app.asar.unpacked/node_modules/os-dns-native/build/Release/obj.target/os_dns_native.node
patchelf: cannot find section '.interp'. The input file is most likely statically linked
Manipulating file: /nix/store/1862jghxakfkchghr3g8gnfsm8bdb2pl-mongodb-compass-1.49.7/lib/mongodb-compass/resources/app.asar.unpacked/node_modules/os-dns-native/build/Release/os_dns_native.node
patchelf: cannot find section '.interp'. The input file is most likely statically linked
Manipulating file: /nix/store/1862jghxakfkchghr3g8gnfsm8bdb2pl-mongodb-compass-1.49.7/lib/mongodb-compass/resources/app.asar.unpacked/node_modules/kerberos/bin/linux-x64-136/kerberos.node
patchelf: cannot find section '.interp'. The input file is most likely statically linked
Manipulating file: /nix/store/1862jghxakfkchghr3g8gnfsm8bdb2pl-mongodb-compass-1.49.7/lib/mongodb-compass/resources/app.asar.unpacked/node_modules/kerberos/build/Release/kerberos.node
patchelf: cannot find section '.interp'. The input file is most likely statically linked
Manipulating file: /nix/store/1862jghxakfkchghr3g8gnfsm8bdb2pl-mongodb-compass-1.49.7/lib/mongodb-compass/resources/app.asar.unpacked/node_modules/kerberos/build/Release/obj.target/kerberos.node
patchelf: cannot find section '.interp'. The input file is most likely statically linked
Manipulating file: /nix/store/1862jghxakfkchghr3g8gnfsm8bdb2pl-mongodb-compass-1.49.7/lib/mongodb-compass/resources/app.asar.unpacked/node_modules/keytar/node_modules/node-addon-api/tools/conversion.js
patchelf: not an ELF executable
patchelf: not an ELF executable
Manipulating file: /nix/store/1862jghxakfkchghr3g8gnfsm8bdb2pl-mongodb-compass-1.49.7/lib/mongodb-compass/resources/app.asar.unpacked/node_modules/keytar/bin/linux-x64-136/keytar.node
patchelf: cannot find section '.interp'. The input file is most likely statically linked
Manipulating file: /nix/store/1862jghxakfkchghr3g8gnfsm8bdb2pl-mongodb-compass-1.49.7/lib/mongodb-compass/resources/app.asar.unpacked/node_modules/keytar/build/Release/keytar.node
patchelf: cannot find section '.interp'. The input file is most likely statically linked
Manipulating file: /nix/store/1862jghxakfkchghr3g8gnfsm8bdb2pl-mongodb-compass-1.49.7/lib/mongodb-compass/resources/app.asar.unpacked/node_modules/keytar/build/Release/obj.target/keytar.node
patchelf: cannot find section '.interp'. The input file is most likely statically linked
Manipulating file: /nix/store/1862jghxakfkchghr3g8gnfsm8bdb2pl-mongodb-compass-1.49.7/lib/mongodb-compass/resources/app.asar.unpacked/node_modules/native-machine-id/build/Release/obj.target/native_machine_id.node
patchelf: cannot find section '.interp'. The input file is most likely statically linked
Manipulating file: /nix/store/1862jghxakfkchghr3g8gnfsm8bdb2pl-mongodb-compass-1.49.7/lib/mongodb-compass/resources/app.asar.unpacked/node_modules/native-machine-id/build/Release/native_machine_id.node
patchelf: cannot find section '.interp'. The input file is most likely statically linked
Manipulating file: /nix/store/1862jghxakfkchghr3g8gnfsm8bdb2pl-mongodb-compass-1.49.7/lib/mongodb-compass/resources/app.asar.unpacked/node_modules/native-machine-id/bin/linux-x64-136/native-machine-id.node
patchelf: cannot find section '.interp'. The input file is most likely statically linked
Manipulating file: /nix/store/1862jghxakfkchghr3g8gnfsm8bdb2pl-mongodb-compass-1.49.7/lib/mongodb-compass/resources/app.asar.unpacked/node_modules/node-addon-api/tools/conversion.js
patchelf: not an ELF executable
patchelf: not an ELF executable
Manipulating file: /nix/store/1862jghxakfkchghr3g8gnfsm8bdb2pl-mongodb-compass-1.49.7/lib/mongodb-compass/resources/app.asar.unpacked/node_modules/interruptor/build/Release/obj.target/interruptor.node
patchelf: cannot find section '.interp'. The input file is most likely statically linked
Manipulating file: /nix/store/1862jghxakfkchghr3g8gnfsm8bdb2pl-mongodb-compass-1.49.7/lib/mongodb-compass/resources/app.asar.unpacked/node_modules/interruptor/build/Release/interruptor.node
patchelf: cannot find section '.interp'. The input file is most likely statically linked
Manipulating file: /nix/store/1862jghxakfkchghr3g8gnfsm8bdb2pl-mongodb-compass-1.49.7/lib/mongodb-compass/resources/app.asar.unpacked/node_modules/interruptor/bin/linux-x64-136/interruptor.node
patchelf: cannot find section '.interp'. The input file is most likely statically linked
Manipulating file: /nix/store/1862jghxakfkchghr3g8gnfsm8bdb2pl-mongodb-compass-1.49.7/lib/mongodb-compass/libEGL.so
patchelf: cannot find section '.interp'. The input file is most likely statically linked
Manipulating file: /nix/store/1862jghxakfkchghr3g8gnfsm8bdb2pl-mongodb-compass-1.49.7/lib/mongodb-compass/libGLESv2.so
patchelf: cannot find section '.interp'. The input file is most likely statically linked
Manipulating file: /nix/store/1862jghxakfkchghr3g8gnfsm8bdb2pl-mongodb-compass-1.49.7/lib/mongodb-compass/MongoDB Compass
/nix/store/jl21ip65dlp7mi2zigcaxg43h0pvmpmr-wrap-gapps-hook/nix-support/setup-hook: line 67: wrapGAppsHookHasRunForOutput: bad array subscript
error: Cannot build '/nix/store/09wn2lakhhgr8x1j8jyvw0fagd3w42r9-mongodb-compass-1.49.7.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/1862jghxakfkchghr3g8gnfsm8bdb2pl-mongodb-compass-1.49.7
       Last 25 log lines:
       > Manipulating file: /nix/store/1862jghxakfkchghr3g8gnfsm8bdb2pl-mongodb-compass-1.49.7/lib/mongodb-compass/resources/app.asar.unpacked/node_modules/keytar/build/Release/keytar.node
       > patchelf: cannot find section '.interp'. The input file is most likely statically linked
       > Manipulating file: /nix/store/1862jghxakfkchghr3g8gnfsm8bdb2pl-mongodb-compass-1.49.7/lib/mongodb-compass/resources/app.asar.unpacked/node_modules/keytar/build/Release/obj.target/keytar.node
       > patchelf: cannot find section '.interp'. The input file is most likely statically linked
       > Manipulating file: /nix/store/1862jghxakfkchghr3g8gnfsm8bdb2pl-mongodb-compass-1.49.7/lib/mongodb-compass/resources/app.asar.unpacked/node_modules/native-machine-id/build/Release/obj.target/native_machine_id.node
       > patchelf: cannot find section '.interp'. The input file is most likely statically linked
       > Manipulating file: /nix/store/1862jghxakfkchghr3g8gnfsm8bdb2pl-mongodb-compass-1.49.7/lib/mongodb-compass/resources/app.asar.unpacked/node_modules/native-machine-id/build/Release/native_machine_id.node
       > patchelf: cannot find section '.interp'. The input file is most likely statically linked
       > Manipulating file: /nix/store/1862jghxakfkchghr3g8gnfsm8bdb2pl-mongodb-compass-1.49.7/lib/mongodb-compass/resources/app.asar.unpacked/node_modules/native-machine-id/bin/linux-x64-136/native-machine-id.node
       > patchelf: cannot find section '.interp'. The input file is most likely statically linked
       > Manipulating file: /nix/store/1862jghxakfkchghr3g8gnfsm8bdb2pl-mongodb-compass-1.49.7/lib/mongodb-compass/resources/app.asar.unpacked/node_modules/node-addon-api/tools/conversion.js
       > patchelf: not an ELF executable
       > patchelf: not an ELF executable
       > Manipulating file: /nix/store/1862jghxakfkchghr3g8gnfsm8bdb2pl-mongodb-compass-1.49.7/lib/mongodb-compass/resources/app.asar.unpacked/node_modules/interruptor/build/Release/obj.target/interruptor.node
       > patchelf: cannot find section '.interp'. The input file is most likely statically linked
       > Manipulating file: /nix/store/1862jghxakfkchghr3g8gnfsm8bdb2pl-mongodb-compass-1.49.7/lib/mongodb-compass/resources/app.asar.unpacked/node_modules/interruptor/build/Release/interruptor.node
       > patchelf: cannot find section '.interp'. The input file is most likely statically linked
       > Manipulating file: /nix/store/1862jghxakfkchghr3g8gnfsm8bdb2pl-mongodb-compass-1.49.7/lib/mongodb-compass/resources/app.asar.unpacked/node_modules/interruptor/bin/linux-x64-136/interruptor.node
       > patchelf: cannot find section '.interp'. The input file is most likely statically linked
       > Manipulating file: /nix/store/1862jghxakfkchghr3g8gnfsm8bdb2pl-mongodb-compass-1.49.7/lib/mongodb-compass/libEGL.so
       > patchelf: cannot find section '.interp'. The input file is most likely statically linked
       > Manipulating file: /nix/store/1862jghxakfkchghr3g8gnfsm8bdb2pl-mongodb-compass-1.49.7/lib/mongodb-compass/libGLESv2.so
       > patchelf: cannot find section '.interp'. The input file is most likely statically linked
       > Manipulating file: /nix/store/1862jghxakfkchghr3g8gnfsm8bdb2pl-mongodb-compass-1.49.7/lib/mongodb-compass/MongoDB Compass
       > /nix/store/jl21ip65dlp7mi2zigcaxg43h0pvmpmr-wrap-gapps-hook/nix-support/setup-hook: line 67: wrapGAppsHookHasRunForOutput: bad array subscript
       For full logs, run:
         nix log /nix/store/09wn2lakhhgr8x1j8jyvw0fagd3w42r9-mongodb-compass-1.49.7.drv
```

### Additional context

Running a previous version works as expected:
```
nix run  --impure "github:nixos/nixpkgs/b8ceba8652dc7acc94db0ebda2c2930270920708#mongodb-compass"
```
starts the UI without any issues.

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.44, NixOS, 26.05 (Yarara), 26.05.20260811.70cc455`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/b0l3b80vwcll1iscnx7f1grribwd1519-source`
```

### Notify maintainers

@friedow 
@iamanaws 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/554488
