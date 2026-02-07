From: "myaaaaaaaaa" <myaaaaaaaaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_gemini-cli-bin_0.25.0_=E2=86=92_0.27.3?=
Date: Sat, 07 Feb 2026 22:17:34 +0000
Message-ID: <488105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488105
X-GitHub-Login: myaaaaaaaaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Package name

gemini-cli-bin

### Upstream version

0.27.3

### Nixpkgs version

0.25.0

### Changelog

_No response_

### Additional context

**r-ryantm** is failing, see https://r.ryantm.com/log/gemini-cli-bin/2026-02-04.log

This appears to be due to `disableUpdateNag` no longer existing. Presumably, the fix is to delete line 40:

https://github.com/NixOS/nixpkgs/blob/00c21e4c93d963c50d4c0c89bfa84ed6e0694df2/pkgs/by-name/ge/gemini-cli-bin/package.nix#L34-L43

Incidentally, is there a way for this package and `gemini-cli` to use the same auto-update settings? They fixed this same issue in #486514 , it would be nice to not have to duplicate efforts here.

### Notify maintainers

@ljxfstorm

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/488105
