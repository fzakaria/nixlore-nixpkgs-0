From: "blackxored" <blackxored@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_samba_4.22.5_=E2=86=92_4.22.6?=
Date: Tue, 02 Dec 2025 01:19:42 +0000
Message-ID: <467002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467002
X-GitHub-Login: blackxored
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Package name

samba

### Upstream version

4.23.3

### Nixpkgs version

4.22.5

### Changelog

#### Changes since 4.22.5

o  Ralph Boehme <slow@samba.org>
   * BUG 15843: macOS Finder client DFS broken on 4.22.0.
   * BUG 15926: Samba 4.22 breaks Time Machine
   * BUG 15927: Spotlight search restriction for shares incomplete and default
     search searches in too many attributes
   * BUG 15931: rpcd_mdssvc may crash because name mangling is not initialized
   * BUG 15933: Only increment lease epoch if a lease was granted

### Additional context

The current version on Nixpkgs-stable has a bug that breaks Time Machine backups. This appears to have been introduced in 4.22.0 and fixed in 4.22.6. Someone please update to at least 4.22.6 (latest is 4.23.3 but some patches don't apply).

### Notify maintainers

@aneeshusa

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
GitHub: https://github.com/NixOS/nixpkgs/issues/467002
