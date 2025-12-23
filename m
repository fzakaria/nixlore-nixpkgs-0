From: "Librist-org" <Librist-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_cups_2.4.15_=E2=86=92_2.4.16?=
Date: Tue, 23 Dec 2025 04:24:29 +0000
Message-ID: <473491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473491
X-GitHub-Login: Librist-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Package name

cups

### Upstream version

2.4.16

### Nixpkgs version

2.4.15

### Changelog

https://github.com/OpenPrinting/cups/releases/tag/v2.4.16

### Additional context

CUPS 2.4.15 freezes apps requesting the GTK print dialog : https://github.com/OpenPrinting/cups/issues/1429
I am experiencing this issue with NixOS 25.11 and Gnome.
Seems to be fixed in version 2.4.16.
I was unable to install version 2.4.16 with an overlay, as it causes the entire system to be recompiled.

### Notify maintainers

@matthewbauer 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/473491
