From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ammonite-3.0.2
Date: Sun, 20 Jul 2025 01:10:05 +0000
Message-ID: <426797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426797
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

nix-shell -p ammonite     

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

https://hydra.nixos.org/build/302810433

### Relevant log output

```console
~ ❯ nix-shell -p ammonite                                                                                                                   20m 41s 12:52:43 PM
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
this derivation will be built:
  /nix/store/r88fc59msj0s10y7lh2fr4p1wfcbbw7i-ammonite-3.0.2.drv
this path will be fetched (79.41 MiB download, 85.05 MiB unpacked):
  /nix/store/019l2rw0rf41fhsi59nfzmnia2x5hbmc-3.3-3.0.2
copying path '/nix/store/019l2rw0rf41fhsi59nfzmnia2x5hbmc-3.3-3.0.2' from 'https://cache.nixos.org'...
building '/nix/store/r88fc59msj0s10y7lh2fr4p1wfcbbw7i-ammonite-3.0.2.drv'...
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
Running phase: fixupPhase
checking for references to /private/tmp/nix-build-ammonite-3.0.2.drv-0/ in /nix/store/qd02fkx5j8iwc20ihba1f3gckp3vghl7-ammonite-3.0.2...
patching script interpreter paths in /nix/store/qd02fkx5j8iwc20ihba1f3gckp3vghl7-ammonite-3.0.2
/nix/store/qd02fkx5j8iwc20ihba1f3gckp3vghl7-ammonite-3.0.2/bin/amm: interpreter directive changed from "#!/bin/sh" to "/nix/store/jg93ssisp2ybs513p4xx5277bq7vdcxb-bash-5.2p37/bin/sh"
stripping (with command strip and flags -S) in  /nix/store/qd02fkx5j8iwc20ihba1f3gckp3vghl7-ammonite-3.0.2/bin
fixupPhase completed in 5 minutes 23 seconds
Running phase: installCheckPhase
Error: Could not find or load main class ammonite.AmmoniteMain
Caused by: java.lang.ClassNotFoundException: ammonite.AmmoniteMain
error: builder for '/nix/store/r88fc59msj0s10y7lh2fr4p1wfcbbw7i-ammonite-3.0.2.drv' failed with exit code 1;
       last 16 log lines:
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > no Makefile or custom buildPhase, doing nothing
       > Running phase: installPhase
       > Running phase: fixupPhase
       > checking for references to /private/tmp/nix-build-ammonite-3.0.2.drv-0/ in /nix/store/qd02fkx5j8iwc20ihba1f3gckp3vghl7-ammonite-3.0.2...
       > patching script interpreter paths in /nix/store/qd02fkx5j8iwc20ihba1f3gckp3vghl7-ammonite-3.0.2
       > /nix/store/qd02fkx5j8iwc20ihba1f3gckp3vghl7-ammonite-3.0.2/bin/amm: interpreter directive changed from "#!/bin/sh" to "/nix/store/jg93ssisp2ybs513p4xx5277bq7vdcxb-bash-5.2p37/bin/sh"
       > stripping (with command strip and flags -S) in  /nix/store/qd02fkx5j8iwc20ihba1f3gckp3vghl7-ammonite-3.0.2/bin
       > fixupPhase completed in 5 minutes 23 seconds
       > Running phase: installCheckPhase
       > Error: Could not find or load main class ammonite.AmmoniteMain
       > Caused by: java.lang.ClassNotFoundException: ammonite.AmmoniteMain
       For full logs, run:
         nix log /nix/store/r88fc59msj0s10y7lh2fr4p1wfcbbw7i-ammonite-3.0.2.drv
 nix log /nix/store/r88fc59msj0s10y7lh2fr4p1wfcbbw7i-ammonite-3.0.2.drv                                                                    х INT 01:06:52 PM
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
checking for references to /private/tmp/nix-build-ammonite-3.0.2.drv-0/ in /nix/store/qd02fkx5j8iwc20ihba1f3gckp3vghl7-ammonite-3.0.2...
patching script interpreter paths in /nix/store/qd02fkx5j8iwc20ihba1f3gckp3vghl7-ammonite-3.0.2
/nix/store/qd02fkx5j8iwc20ihba1f3gckp3vghl7-ammonite-3.0.2/bin/amm: interpreter directive changed from "#!/bin/sh" to "/nix/store/jg93ssisp2ybs513p4xx5277bq7vd>
stripping (with command strip and flags -S) in  /nix/store/qd02fkx5j8iwc20ihba1f3gckp3vghl7-ammonite-3.0.2/bin
fixupPhase completed in 5 minutes 23 seconds
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
Error: Could not find or load main class ammonite.AmmoniteMain
Caused by: java.lang.ClassNotFoundException: ammonite.AmmoniteMain
```

### Additional context

_No response_

### System metadata

nix-shell -p nix-info --run "nix-info -m"                                                                                                       01:08:37 PM
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.5.0, macOS 15.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/nc1dk436v1pam5xxf83j9yaasm7avvb8-source`

### Notify maintainers
@NeQuissimus 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/426797
