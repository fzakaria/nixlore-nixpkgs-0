From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virtualisation.kvmgt: module docstrings don't specify what to set on the host & the guest
Date: Tue, 05 May 2026 14:49:47 +0000
Message-ID: <516891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516891
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the problem

So I wanted to try `virtualisation.kvmgt.enable` today, and from reading the docstring of it, it is not clear whether the host should set `virtualisation.kvmgt.enable` or the guest. Similarly, it is not clear in the sentence:

https://github.com/NixOS/nixpkgs/blob/a562b8de42a091b9a6174b8a63ada15e746e3007/nixos/modules/virtualisation/kvmgt.nix#L28-L29

<yourusername> is on the host or the guest?

### Notify maintainers

@Patryk27 is the official maintainer so it seems:

https://github.com/NixOS/nixpkgs/blob/a562b8de42a091b9a6174b8a63ada15e746e3007/nixos/modules/virtualisation/kvmgt.nix#L102

And it seems a deleted GitHub account `@gnidora` has written most of the module in https://github.com/NixOS/nixpkgs/commit/a3e239ac6233dc895edaf90d8d4ba6728d4d4a41 . A few more users have edited the file a little bit:

- @abbradar in https://github.com/NixOS/nixpkgs/commit/13b815603077abd0bcfcf412f9fbb28df2320ff3
- @eadwu in https://github.com/NixOS/nixpkgs/commit/180d1d37b28a92cf544a6bdc7834733819be3ad8
- @Mic92 in https://github.com/NixOS/nixpkgs/commit/505d241ee3905166206d9a8a2f13a01b60659ed2 & https://github.com/NixOS/nixpkgs/commit/85aae79ca1dbdd592f631ce2d6719f648c35f0e3

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this request is not already implemented in the latest [NixOS](https://nixos.org/manual/nixos/unstable/) or [Nixpkgs](https://nixos.org/manual/nixpkgs/unstable/) manuals.
- [x] I assert that this is not a [duplicate of an existing documentation issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+documentation%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/516891
