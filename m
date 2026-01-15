From: "tbertels" <tbertels@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Automatic updates: is passthru.updateScript actually needed?
Date: Thu, 15 Jan 2026 11:22:00 +0000
Message-ID: <480342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480342
X-GitHub-Login: tbertels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the problem

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#automatic-package-updates says that

> Nixpkgs periodically tries to update all packages that have a `passthru.updateScript` attribute.

But [nixpkgs-update](https://github.com/nix-community/nixpkgs-update) is used by [r-ryantm](https://wiki.nixos.org/wiki/R-ryantm) for automated updates (through creating [update pull requests](https://github.com/NixOS/nixpkgs/issues?q=is%3Apr%20author%3Ar-ryantm)), if the package does not specify an updateScript.

Proof: #480260 ([log](https://nixpkgs-update-logs.nix-community.org/zapzap/2026-01-15.log)) and https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/za/zapzap/package.nix 

### Proposed solution

This sentence should be changed to follow https://wiki.nixos.org/wiki/Nixpkgs/Automatic_Updates

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/480342
