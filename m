From: "flexxyfluxx" <flexxyfluxx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: (MIS-LABELED; SEE LATER ISSUE INSTEAD) Build failure: ghdl-llvm
Date: Sat, 25 Oct 2025 09:22:49 +0000
Message-ID: <455490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455490
X-GitHub-Login: flexxyfluxx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

ghdl-llvm fails to build.

### Steps to reproduce

nix-shell -p ghdl-llvm

### Expected behaviour

It builds without errors

### Screenshots

_No response_

### Relevant log output

```console
$ nix-shell -p ghdl-llvm
this derivation will be built:
  /nix/store/yimcag9x6wq5r3yzkrdcxhs8mzcz4b8q-ghdl-llvm-5.1.1.drv
building '/nix/store/yimcag9x6wq5r3yzkrdcxhs8mzcz4b8q-ghdl-llvm-5.1.1.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/4g9vq6038chpc8ab1xw4kmnqvc7k1b1n-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#!/bin/sh" to "/nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bash-5.3p3/bin/sh"
configure flags: --prefix=/nix/store/ij4f8w7wg4cw4vsl53g9raiaz50jk9y4-ghdl-llvm-5.1.1 --disable-werror --enable-synth --with-llvm-config=/nix/store/j6ri9hih7lqnyyp1i6has8xwcvkiy3zj-llvm-21.1.1-dev/bin/llvm-config
gcc (GCC) 13.4.0
Copyright (C) 2023 Free Software Foundation, Inc.
This is free software; see the source for copying conditions.  There is NO
warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.

Use full IEEE library
Build machine is: x86_64-unknown-linux-gnu
Unhandled version llvm 21.1.1
error: Cannot build '/nix/store/yimcag9x6wq5r3yzkrdcxhs8mzcz4b8q-ghdl-llvm-5.1.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/ij4f8w7wg4cw4vsl53g9raiaz50jk9y4-ghdl-llvm-5.1.1
       Last 17 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/4g9vq6038chpc8ab1xw4kmnqvc7k1b1n-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > patching script interpreter paths in ./configure
       > ./configure: interpreter directive changed from "#!/bin/sh" to "/nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bash-5.3p3/bin/sh"
       > configure flags: --prefix=/nix/store/ij4f8w7wg4cw4vsl53g9raiaz50jk9y4-ghdl-llvm-5.1.1 --disable-werror --enable-synth --with-llvm-config=/nix/store/j6ri9hih7lqnyyp1i6has8xwcvkiy3zj-llvm-21.1.1-dev/bin/llvm-config
       > gcc (GCC) 13.4.0
       > Copyright (C) 2023 Free Software Foundation, Inc.
       > This is free software; see the source for copying conditions.  There is NO
       > warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
       >
       > Use full IEEE library
       > Build machine is: x86_64-unknown-linux-gnu
       > Unhandled version llvm 21.1.1
       For full logs, run:
         nix log /nix/store/yimcag9x6wq5r3yzkrdcxhs8mzcz4b8q-ghdl-llvm-5.1.1.drv
```

### Additional context

Seems to be the same error as #272877

Possibly related to #447662 (mainly because theyre happening at similar times to very similar packages)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.1, NixOS, 25.11 (Xantusia), 25.11.20251009.0b4defa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/3mpwmcgcjld1jxr5r0allm3c0qkxvcfx-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/455490
