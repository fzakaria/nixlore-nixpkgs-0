From: "CheezuzCrust" <CheezuzCrust@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_plasma-bigscreen_5.27.11_=E2=86=92_6.x.x?=
Date: Thu, 24 Jul 2025 14:33:41 +0000
Message-ID: <428077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428077
X-GitHub-Login: CheezuzCrust
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Package name

libsForQt5.plasma-bigscreen

### Upstream version

6.x.x

### Nixpkgs version

5.27.11

### Changelog

updated for plasma 6, better UI

### Additional context

Recently, plasma-bigscreen has seen a slight revival. It would be great to offer the latest plasma bigscreen for nixos users and to make it as easy to use as the plasma 6 desktop:

```nix
#illustration of the possible simplicity / suggestion for the config options
services = {
  desktopManager.plasma6-bigscreen.enable = true;
  displayManager.sddm.enable = true;
  displayManager.sddm.wayland.enable = true;
};
```
Alternatively, what DE do you guys use for your nixos-powered tv-boxes?


### Notify maintainers


@ttuegel 
@nyanloutre 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/428077
