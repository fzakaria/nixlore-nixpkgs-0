From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: isabelle z3
Date: Thu, 05 Feb 2026 08:27:57 +0000
Message-ID: <487162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487162
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

nix build 

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
nix build .#isabelle
error: builder for '/nix/store/94c42fmhjqs3frx7zjycy2gvwk8m8449-z3-4.14.0.drv' failed with exit code 1;
       last 25 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/c5flfb5fxlc0lvq9170fnslg9h7imkky-source
       > source root is source
       > Running phase: patchPhase
       > applying patch /nix/store/6712zcinlp9cws2h0rzinhrr781nk0v3-fix-pkg-config-paths.patch
       > patching file z3.pc.cmake.in
       > applying patch /nix/store/97ig5rqad585m3b16v7h6147vcmk3mmm-preserve-the-initial-state-of-the-solver.patch
       > patching file src/opt/opt_solver.cpp
       > applying patch /nix/store/5x4r6h4kb9mi5j1s9nig4gdzv33pfsfp-cosmetic-changes-to-i.patch
       > patching file src/api/api_polynomial.cpp
       > applying patch /nix/store/hzcxi5255k6wz7k4qzyzcb47wvsb686f-fix-memory-corruption.patch
       > patching file src/api/api_polynomial.cpp
       > can't find file to patch at input line 84
       > Perhaps you used the wrong -p or --strip option?
       > The text leading up to this was:
       > --------------------------
       > |diff --git a/src/test/api_polynomial.cpp b/src/test/api_polynomial.cpp
       > |index 5a01ea0fa142083990fa28559f0bc232d6fffebf..d30469127c275d05d76030f8da3af6f956bab22d 100644
       > |--- a/src/test/api_polynomial.cpp
       > |+++ b/src/test/api_polynomial.cpp
       > --------------------------
       > File to patch:
       > Skip this patch? [y]
       > Skipping patch.
       > 1 out of 1 hunk ignored
       For full logs, run 'nix log /nix/store/94c42fmhjqs3frx7zjycy2gvwk8m8449-z3-4.14.0.drv'.
error: 1 dependencies of derivation '/nix/store/hl96823h8ixs34d2l033wjn61yw3fnxr-vampire-for-isabelle-4.8.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qpili7dqalgrdj3k7r1wgkll6vd70xzw-isabelle-2025-2.drv' failed to build
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.8-cachyos, NixOS, 26.05 (Yarara), 26.05.20260204.00c21e4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/user/.config/nix/nix.conf:/home/user/.config/kdedefaults/nix/nix.conf:/nix/store/h9f67hzl7xkns4zchq8p0g544rf7vxvj-plasma-workspace-6.5.5/etc/xdg/nix/nix.conf:/nix/store/iy6ydn582qgi9zqadqlijci1airab53y-kglobalacceld-6.5.5/etc/xdg/nix/nix.conf:/nix/store/sw7v4ls1qln4ybs8xxmcg3yn7zbdvxrq-baloo-6.22.0/etc/xdg/nix/nix.conf:/home/user/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/user/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/user/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/user/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/user/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/jfjg3jxpa1gcf32nnljwm7fmirl16yj4-lix-2.93.3/share`
 - nixpkgs: `/nix/store/ih9vmk2a3mrk6vhmibqzji6kjc6parzp-source`



### Notify maintainers

@thoughtpolice @ttuegel @numinit    @jvanbruegge @sempiternal-aurora



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/487162
