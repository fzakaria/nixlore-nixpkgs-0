From: "acuteaura" <acuteaura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: emulationstation-de
Date: Sat, 21 Jun 2025 09:49:28 +0000
Message-ID: <418681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418681
X-GitHub-Login: acuteaura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

```
NIXPKGS_ALLOW_INSECURE=1 nix build --impure nixpkgs/nixos-unstable#emulationstation-de
```

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package. (to my knowledge, Hydra also timed out)

### Link to Hydra build job

_No response_

### Relevant log output

```console
… caused by explicit throw
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/pkgs/by-name/li/libjpeg_turbo/package.nix:92:19:
           91|     updateScript = nix-update-script { };
           92|     dev_private = throw "not supported anymore";
             |                   ^
           93|     tests = {

       error: not supported anymore
```

### Additional context

Broken by 608422bd4ba434d02278602bc74c46d10bfde2ba (cc @vcunat)

### System metadata

(this prevented my nixos-rebuild to unstable, so not relevant, really)

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.11, NixOS, 25.05 (Warbler), 25.05.20250615.6c64dab`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/aurelia/.config/nix/nix.conf:/nix/store/ssfkvxrd68vrzaq4vdqgsb8zibhrymh1-plasma-workspace-6.3.5/etc/xdg/nix/nix.conf:/nix/store/z3g4dwarljcs8d8fy94aqg5jcl37wd4k-kglobalacceld-6.3.5/etc/xdg/nix/nix.conf:/nix/store/mqvk0h19v29hvvhs2v8wv4q60brl9ngi-baloo-6.14.0/etc/xdg/nix/nix.conf:/home/aurelia/.config/kdedefaults/nix/nix.conf:/nix/store/ssfkvxrd68vrzaq4vdqgsb8zibhrymh1-plasma-workspace-6.3.5/etc/xdg/nix/nix.conf:/nix/store/z3g4dwarljcs8d8fy94aqg5jcl37wd4k-kglobalacceld-6.3.5/etc/xdg/nix/nix.conf:/nix/store/mqvk0h19v29hvvhs2v8wv4q60brl9ngi-baloo-6.14.0/etc/xdg/nix/nix.conf:/home/aurelia/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/aurelia/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/aurelia/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/aurelia/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/aurelia/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/wb91j9c6gm6fqn30jxc4jf2nfs4mb4s8-lix-2.91.1/share`
 - nixpkgs: `/nix/store/2dxcfxs68pbrvhr2ygh1clwnwg692k1f-source`
```

### Notify maintainers

@ivarmedi 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/418681
