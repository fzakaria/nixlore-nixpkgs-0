From: "EgorSK3" <EgorSK3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_openscreen_1.4.0_=E2=86=92_2.2.2?=
Date: Sat, 07 Nov 2026 10:54:47 +0000
Message-ID: <584380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/584380
X-GitHub-Login: EgorSK3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Package name

openscreen

### Upstream version

2.2.2

### Nixpkgs version

1.4.0

### Changelog

https://github.com/getopenscreen/openscreen/releases

### Additional context

The `openscreen` package in nixpkgs is currently at version 1.4.0, while the latest upstream release is 2.2.2.

Could the package be updated to the latest upstream version?

Upstream already provides an official Nix flake and NixOS module, which should make the update straightforward:

- `nix run github:getopenscreen/openscreen`
- `nix profile install github:getopenscreen/openscreen`
- NixOS module: `openscreen.nixosModules.default`
- Home Manager module: `openscreen.homeManagerModules.default`

Updating the package would let NixOS users install OpenScreen natively instead of relying on AppImage + `nix-ld` workarounds.

- Upstream repository: https://github.com/getopenscreen/openscreen
- Latest release: https://github.com/getopenscreen/openscreen/releases
- Current nixpkgs package: https://github.com/NixOS/nixpkgs/blob/nixpkgs-unstable/pkgs/by-name/op/openscreen/package.nix

### Notify maintainers

@EtienneLescot 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/584380
