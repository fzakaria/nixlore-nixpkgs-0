From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd: Connection to the local host terminated.
Date: Wed, 25 Feb 2026 07:58:30 +0000
Message-ID: <493934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493934
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

```
machinectl shell
Connected to the local host. Press ^] three times within 1s to exit session.

Connection to the local host terminated.
```

similar behaviour to this old bug https://github.com/systemd/systemd/issues/1139

### Steps to reproduce

update the system. my system was with systemd 258. system 258 was ok. recent updates brought systemd 259 and I noticed this problem.

### Expected behaviour

not terminated

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

my system is working correctly after I recompiled systemd 258 against lastest nixpkgs and set systemd.package to 258. I copied systemd from commit 3ca49aa290e92b6a885e8c0045033fe2538a4977 and removed disallowedRequisites to make it build with latest nixpkgs nixos-unstable branch.

so systemd.package is the problem

systemd258 is available on my nur repo https://github.com/mio-19/nurpkgs [nur.repos.mio.systemd258](https://github.com/nix-community/nur-combined/tree/main/repos/mio/by-name/systemd258/package.nix#L1021)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.3-cachyos, NixOS, 26.05 (Yarara), 26.05.19700101.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/user/.config/nix/nix.conf:/home/user/.config/kdedefaults/nix/nix.conf:/nix/store/l759fznhh6v9k52ajyfbzj74zrlxs4im-plasma-workspace-6.6.0/etc/xdg/nix/nix.conf:/nix/store/0bwqg1i4lr06kyzc5masia75hfialfin-kglobalacceld-6.6.0/etc/xdg/nix/nix.conf:/nix/store/vwpccqcf5irvhyvnbcdpjag6gf7zhdb6-baloo-6.23.0/etc/xdg/nix/nix.conf:/home/user/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/user/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/user/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/user/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/user/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/4zjd1c1y99a9fzbfqg3i52b4m2q5qpa7-lix-2.93.3/share`
 - nixpkgs: `/nix/store/f2jrgiaj35ncshqi41x5ffrvhym039an-nixpkgs-patched`



### Notify maintainers

@flokli @ElvishJerricco @LordGrimmauld @aanderse @arianvp

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/493934
