From: "2403772980ygy" <2403772980ygy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_hol_k.14_=E2=86=92_t.2?=
Date: Thu, 02 Oct 2025 01:49:11 +0000
Message-ID: <447875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447875
X-GitHub-Login: 2403772980ygy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Package name

hol

### Upstream version

t.2(trindemossen-2)

### Nixpkgs version

k.14(kananaskis-14(

### Changelog

_No response_

### Additional context

I tried changing the sources and versions (sources are from github, as the sourceforge mirror does not have this version), yet the build failed with an error like:
```
link-to-sigobj                                           src/hol88  (0s)FAIL<7F>
 /bin/sh: /nix/store/brynwmbgdriw8f27m29ba32g6igb7f7z-hol4-t.2/src/hol-trindemossen-2linkToSigobj: not found
 Full log: /nix/store/brynwmbgdriw8f27m29ba32g6igb7f7z-hol4-t.2/src/hol-trindemossen-2/src/hol88/.hol/logs/link-to-sigobj
```
It seems that the linkToSigobj is currently bin/linkToSigobj, which strangely cannot be found.
I am not familiar with the build process of HOL anyway, so I'll leave it to the maintainers.
I have to note that the source location for emacs plugins have been moved from tools to tools/editor-modes/emacs as a potential breaking change.

### Notify maintainers

@laMudri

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
GitHub: https://github.com/NixOS/nixpkgs/issues/447875
