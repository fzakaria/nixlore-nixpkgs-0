From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: simple-scan: only first page is scanned from feeder.
Date: Tue, 23 Dec 2025 13:02:59 +0000
Message-ID: <473574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473574
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

When you scan a multiple-page document from the scanner feeder, in `simple-scan` appears only the first page.

### Steps to reproduce

1. start 'simple-scan'
2. I select my scanner (see above for model)
3- In the upper-left corner, click the "three dots" to the right of the "scan" button, and select "All pages from feeder".
4. Put a multiple-page document in the scanner feeder.
5. In simple-scan, press the "scan" button.
6- All document pages in the scanner feeder are correctly passing through the scanner and land in the output tray. However, simple-scan only shows the first page.

Notes

- This problem has happened every time I tried to scan from the feeder since I upgraded from nixos-25.05 with GNOME 48 to nixos-25.11 with GNOME 49.
- I never had the problem with any prior version installed via NixOS from nixos-21.11 with GNOME 41.


### Expected behaviour

All document pages in the feeder should appear in 'simple-scan'.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

There is an upstream bug report https://gitlab.gnome.org/GNOME/simple-scan/-/issues/510

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.62, NixOS, 25.11 (Xantusia), 25.11.1734.c8cfcd6ccd42`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/cyhkpcc06gv501j5780x3spgwk5d8blw-nixos-25.11/nixos`


### Notify maintainers

@NixOS/gnome @jtojnar 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/473574
