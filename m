From: "GodTamIt" <GodTamIt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: webull-desktop: Patch fails to apply on `curl-8.10.0`
Date: Tue, 30 Jun 2026 16:51:16 +0000
Message-ID: <537123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537123
X-GitHub-Login: GodTamIt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

```
       > structuredAttrs is enabled
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/0pc87hvssk2xbbgaadz34n3x680ql8yc-curl-8.10.0.tar.xz
       > source root is curl-8.10.0
       > separate-debug-info: recording checksum of source files for debug support...
       > setting SOURCE_DATE_EPOCH to timestamp 1726033055 of file "curl-8.10.0/winbuild/makedebug.bat"
       > Running phase: patchPhase
       > applying patch /nix/store/0c6qppj55m3c4m2gcg36sfgr08iyj91i-fix-wakeup-consumption.patch
       > patching file lib/multi.c
       > Hunk #1 FAILED at 2703.
       > 1 out of 1 hunk FAILED -- saving rejects to file lib/multi.c.rej
```

### Steps to reproduce

Bump to latest version of `nixos-unstable` and try to build a flake with `webull-desktop`

### Expected behaviour

Patch should apply cleanly.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.9-xanmod1, NixOS, 26.05 (Yarara), 26.05.20260523.64c08a7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/ii34d479w4208qvkzdfhzj800a2yafzm-source`

### Notify maintainers

@fauxmight 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/537123
