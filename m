From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update Request: xla: update to llvm beyond 18
Date: Mon, 31 Aug 2026 18:54:35 +0000
Message-ID: <558504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/558504
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Package name

xla

### Upstream version

none

### Nixpkgs version

0-unstable-2026-02-21

### Changelog

_No response_

### Additional context

llvm 18 is going to be removed from nixpkgs soon, and `xla` is one of the few remaining dependents. it currently pins an llvm 18 stdenv for clang at https://github.com/NixOS/nixpkgs/blob/2f51655cecb578307e589b54d57c4c69e59f911f/pkgs/by-name/xl/xla/package.nix#L15-L24

accordingly, xla needs to be migrated to some newer llvm version. we were trying to bump the pin to llvm 19 ourselves, but it failed, with some different failure than that comment seems to mention. here are our build logs: [xla.log](https://github.com/user-attachments/files/31658441/xla.log). we would experiment some more, but building xla is prohibitively expensive on our system (took over ten hours to get to the point where it failed). we would very much appreciate any help in migrating to a newer llvm version. thanks!


### Notify maintainers

@samuela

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
GitHub: https://github.com/NixOS/nixpkgs/issues/558504
