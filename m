From: "rkunschke" <rkunschke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdePackages.kmail: kmail fails to start with segmentation fault
Date: Thu, 04 Sep 2025 11:01:24 +0000
Message-ID: <440118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440118
X-GitHub-Login: rkunschke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When I try to open kmail nothing happens beside a notification that tells kmail crashed. The console output shows a error message about missing pipewire library and a segmentation fault.

### Steps to reproduce

1. open kmail
2. crash

### Expected behaviour

kmail should spawn its window


### Relevant log output

```console
qt.multimedia.symbolsresolver: Couldn't load pipewire-0.3 library
qt.multimedia.symbolsresolver: Couldn't resolve pipewire-0.3 symbols
org.kde.pim.pimcommonactivities: Plasma activities is not running:  1
*** KMail got signal 11 (Exiting)
*** Dead letters dumped.
KCrash: Application '.kmail-wrapped' crashing... crashRecursionCounter = 2
[1]    7328 segmentation fault (core dumped)  kmail
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.4-cachyos, NixOS, 25.11 (Xantusia), 25.11.20250902.d0fc308`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.11.0) 2.31.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/8vfhnwmmzqqzy97q9c5m4bzyaqqf63zy-source`

### Notify maintainers

There are no maintainers listed in the related kde, gear, and kmail nix files. I'll guess @K900 is the maintainer of kde packages.
@K900 Thank you for maintaining these packages :)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/440118
