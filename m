From: "Syntac" <Syntac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_code-cursor_3.27.22_=E2=86=92_3.33.38?=
Date: Thu, 10 Dec 2026 16:32:26 +0000
Message-ID: <600405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600405
X-GitHub-Login: Syntac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Package name

code-cursor

### Upstream version

3.33.38

### Nixpkgs version

3.27.22

### Changelog

_No response_

### Additional context

Between versions 3.29.15 and 3.30.14 the build starts failling (tested on linux-x86_64):
- `buildVscode` expects a ripgrep binary at `@vscode/ripgrep/bin/` but from 3.30 onwards it is at `@cursor/ripgrep-{systemArch}/bin/` (both inside `/usr/share/cursor/resources/app/node_modules/` in the .AppImage). The path is hard-coded into the postPatch phase.

I have tried to fix it locally but haven't settled on a solution.
Please let me know however, should I be able to help!

### Notify maintainers


@aspauldingcode @Prince213 @qweered 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/600405
