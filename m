From: "NireBryce" <NireBryce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Teamspeak3: qtwebengine-5.15.19 is insecure, unmaintained
Date: Thu, 04 Sep 2025 01:48:01 +0000
Message-ID: <440030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440030
X-GitHub-Login: NireBryce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

upgrading a system with the teamspeak3 package (via home-manager, if it matters) throws 

```
error: Package ‘qtwebengine-5.15.19’ in /nix/store/8vfhnwmmzqqzy97q9c5m4bzyaqqf63zy-source/pkgs/development/libraries/qt-5/modules/qtwebengine.nix:442 is marked as insecure, refusing to evaluate.
┃ 
┃ 
┃        Known issues:
┃         - qt5 qtwebengine is unmaintained upstream since april 2025.
┃        It is based on chromium 87.0.4280.144, and supposedly patched up to 135.0.7049.95 which is outdated.
┃ 
┃        Security issues are frequently discovered in chromium.
┃        The following list of CVEs was fixed in the life cycle of chromium 138 and likely also affects qtwebengine:
┃        - CVE-2025-8879
┃        - CVE-2025-8880
┃        - CVE-2025-8901
┃        - CVE-2025-8881
┃        - CVE-2025-8882
┃        - CVE-2025-8576
┃        - CVE-2025-8577
┃        - CVE-2025-8578
┃        - CVE-2025-8579
┃        - CVE-2025-8580
┃        - CVE-2025-8581
┃        - CVE-2025-8582
┃        - CVE-2025-8583
┃        - CVE-2025-8292
┃        - CVE-2025-8010
┃        - CVE-2025-8011
┃        - CVE-2025-7656
┃        - CVE-2025-6558 (known to be exploited in the wild)
┃        - CVE-2025-7657
┃        - CVE-2025-6554
┃        - CVE-2025-6555
┃        - CVE-2025-6556
┃        - CVE-2025-6557
┃ 
┃        The actual list of CVEs affecting qtwebengine is likely much longer,
┃        as this list is missing issues fixed in chromium 136/137 and even more
┃        issues are continuously discovered and lack upstream fixes in qtwebengine.
```

### Steps to reproduce

upgrading system, in my case with home-manager

### Expected behaviour

QT web engine moved to QT6?

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I use flakes

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.42, NixOS, 25.11 (Xantusia), 25.11.20250902.d0fc308`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `""`
 - nixpkgs: `/nix/store/pxnx7dbr0pz3qpgw2r315wdbb00afdw7-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/440030
