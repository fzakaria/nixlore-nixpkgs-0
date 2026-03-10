From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: linuxKernel.kernels.linux_zen
Date: Tue, 10 Mar 2026 19:33:33 +0000
Message-ID: <498620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498620
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

- `nix build nixpkgs/nixos-25.11#linuxKernel.kernels.linux_zen`


### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/323832088

### Relevant log output

```console
GOT: #
GOT: # configuration written to .config
GOT: #
GOT: make[1]: Leaving directory '/build/source/build'
GOT: make: Leaving directory '/build/source'
...
error: option not set correctly: PREEMPT (wanted 'y', got 'n')
...
```

### Additional context

Probably broken since https://github.com/NixOS/nixpkgs/pull/494313, but havent bisected it

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.13-zen1, NixOS, 25.11 (Xantusia), 25.11.20260306.71caefc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/kiskae/.config/nix/nix.conf:/nix/store/fjkhr5kdp3lcb67jdwlh226mryahijls-plasma-workspace-6.5.5/etc/xdg/nix/nix.conf:/nix/store/fdsw4hps5hbbl1k2b0pxdj47pvza2a5j-kglobalacceld-6.5.5/etc/xdg/nix/nix.conf:/nix/store/0gjc3s1za2x3x77946v5y5ldg8anz47h-baloo-6.20.0/etc/xdg/nix/nix.conf:/home/kiskae/.config/kdedefaults/nix/nix.conf:/nix/store/fjkhr5kdp3lcb67jdwlh226mryahijls-plasma-workspace-6.5.5/etc/xdg/nix/nix.conf:/nix/store/fdsw4hps5hbbl1k2b0pxdj47pvza2a5j-kglobalacceld-6.5.5/etc/xdg/nix/nix.conf:/nix/store/0gjc3s1za2x3x77946v5y5ldg8anz47h-baloo-6.20.0/etc/xdg/nix/nix.conf:/home/kiskae/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/kiskae/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/kiskae/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/kiskae/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/cy71micgi028x6y7paj45xyj1sw8jclq-lix-2.94.0/share`
 - nixpkgs: `/nix/store/arylzmnn080w2i8hi0x45pgkd3mmp53r-source`
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.13-zen1, NixOS, 25.11 (Xantusia), 25.11.20260306.71caefc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/kiskae/.config/nix/nix.conf:/nix/store/fjkhr5kdp3lcb67jdwlh226mryahijls-plasma-workspace-6.5.5/etc/xdg/nix/nix.conf:/nix/store/fdsw4hps5hbbl1k2b0pxdj47pvza2a5j-kglobalacceld-6.5.5/etc/xdg/nix/nix.conf:/nix/store/0gjc3s1za2x3x77946v5y5ldg8anz47h-baloo-6.20.0/etc/xdg/nix/nix.conf:/home/kiskae/.config/kdedefaults/nix/nix.conf:/nix/store/fjkhr5kdp3lcb67jdwlh226mryahijls-plasma-workspace-6.5.5/etc/xdg/nix/nix.conf:/nix/store/fdsw4hps5hbbl1k2b0pxdj47pvza2a5j-kglobalacceld-6.5.5/etc/xdg/nix/nix.conf:/nix/store/0gjc3s1za2x3x77946v5y5ldg8anz47h-baloo-6.20.0/etc/xdg/nix/nix.conf:/home/kiskae/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/kiskae/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/kiskae/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/kiskae/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/cy71micgi028x6y7paj45xyj1sw8jclq-lix-2.94.0/share`
 - nixpkgs: `/nix/store/arylzmnn080w2i8hi0x45pgkd3mmp53r-source`


### Notify maintainers

@thiagokokada
@jerrysm64
@axertheaxe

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
GitHub: https://github.com/NixOS/nixpkgs/issues/498620
