From: "somasis" <somasis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_Equibop:_2.1.7_=E2=86=92_3.1.3?=
Date: Mon, 24 Nov 2025 04:01:39 +0000
Message-ID: <464455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464455
X-GitHub-Login: somasis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Package name

equibop

### Upstream version

3.1.3

### Nixpkgs version

2.1.7

### Changelog

_No response_

### Additional context

Equibop has had a lot of new releases since 2.1.7, with the Nixpkgs package last being updated 2025-10-07. I tried bumping it with `nix-update`, but first I ran into issues with the `disable_update_checking.patch` file not applying to the latest version. Then, I discovered that in the time since, [they have changed the build system from using `pnpm` to using `bun`](https://github.com/Equicord/Equibop/releases/tag/v3.0.0). Some plugins (notably, the plugin that provides Rich Presence support via arRPC—now it wants another project called arRPC-bun, apparently) are now asking for a newer version of Equicord in order to work.

From looking around, it doesn't look like there's any sort of infrastructure for packaging things with bun in Nixpkgs, though there are out-of-Nixpkgs methods like [bun2nix](https://nix-community.github.io/bun2nix).

### Notify maintainers

@NotAShelf 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/464455
