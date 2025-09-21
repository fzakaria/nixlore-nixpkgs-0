From: "prettymuchbryce" <prettymuchbryce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Module Request: nixos/opensnitch: Create network_aliases.json
Date: Sun, 21 Sep 2025 22:34:44 +0000
Message-ID: <445086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445086
X-GitHub-Login: prettymuchbryce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the proposed module

Since version 1.7.0 OpenSnitch has supported an `/etc/opensnitchd/network_aliases.json` file. This file is necessary for using the built in "LAN" and "MULTICAST" network options provided in the UI. Currently when selecting these options and clicking "save" the user is presented with the error "Error applying rule: (2) error compiling list rule: CIDR parsing error: invalid CIDR address: LAN".

The default contents of this file are provided in the opensnitch repository [here](https://github.com/evilsocket/opensnitch/blob/4b22fde120cdcc70b3930cbfe10a78a40951f379/daemon/network_aliases.json).

Both the [rpm package](https://github.com/evilsocket/opensnitch/blob/4b22fde120cdcc70b3930cbfe10a78a40951f379/utils/packaging/daemon/rpm/opensnitch.spec#L62-L66), and the [debian package](https://github.com/evilsocket/opensnitch/blob/4b22fde120cdcc70b3930cbfe10a78a40951f379/utils/packaging/daemon/deb/debian/opensnitch.install#L4) create this file using the default contents.

Would it be possible for the NixOS module to do the same so that the UI functions as expected?

https://github.com/user-attachments/assets/2ae27920-70d8-46ae-8e19-0e61799fa53b

### Additional context

_No response_

### Notify maintainers

@onny @LordGrimmauld

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this module does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+module+%28new%29%22) or in [NixOS Unstable](https://search.nixos.org/options?channel=unstable).
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%229.needs%3A+module+%28new%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/445086
