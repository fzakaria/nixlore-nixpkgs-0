From: "bugsbugsbux" <bugsbugsbux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_libgbm_25.1.0_=E2=86=92_25.3.4?=
Date: Tue, 03 Feb 2026 20:41:52 +0000
Message-ID: <486674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486674
X-GitHub-Login: bugsbugsbux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Package name

libgbm

### Upstream version

25.3.4

### Nixpkgs version

25.1.0

### Changelog

_No response_

### Additional context

my quickemu VMs eat all my host's memory and crash. apparently (<https://github.com/quickemu-project/quickemu/issues/1724>) this is fixed with mesa 25.2.2, but i believe i never get this mesa version because quickemu depends on qemu which depends on libgbm which is version 25.1.0

so please update libgbm and, if possible, also update the version in the 25.11 channel to the matching mesa version

if you split the libgbm package from mesa and now have to update it separately, maybe put a comment to the mesa version string to check whether it is reasonable to also update libgbm (<https://github.com/NixOS/nixpkgs/pull/338109>)

### Notify maintainers

@K900 @vcunat

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/486674
