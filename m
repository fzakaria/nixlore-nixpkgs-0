From: "c0d3m0nky" <c0d3m0nky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plexamp: Media keys stopped working on latest 4.13 build on Plasma Wayland
Date: Fri, 19 Dec 2025 17:50:14 +0000
Message-ID: <472462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472462
X-GitHub-Login: c0d3m0nky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

When running Plasma does not register it as a media player and none of the media keys work, reverting to 4.12 fixes it

Additionally, when launched I'm prompted for new global shortcuts from org.chromium.Chromium with

### Steps to reproduce

1. Launch app
2. Start song
3. Press Play/Pause, Next, or Previous media keys


### Expected behaviour

Plasma sys tray media applet is shown and media keys perform their intended actions

### Screenshots

_No response_

### Relevant log output

```console
No difference in log between working and broken versions
```

### Additional context

Operating System: NixOS 25.11
KDE Plasma Version: 6.5.3
KDE Frameworks Version: 6.20.0
Qt Version: 6.10.1
Kernel Version: 6.17.10 (64-bit)
Graphics Platform: Wayland
Processors: 12 × AMD Ryzen 7 5700G with Radeon Graphics
Memory: 16.5 GiB of RAM (16.1 GiB usable)
Graphics Processor: NVIDIA GeForce RTX 3070
Manufacturer: QEMU
Product Name: Standard PC (Q35 + ICH9, 2009)
System Version: pc-q35-9.2

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.10, NixOS, 25.11 (Xantusia), 25.11.746.1aab89277eb2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11, nixpkgs-unstable"`
 - nixpkgs: `/nix/store/p1ivfzb0j133y891ak0vg998g7lhlb0n-nixos-25.11/nixos`



### Notify maintainers

@r-ryantm 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/472462
