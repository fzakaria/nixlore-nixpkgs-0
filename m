From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: microsoft-edge: no active committer in meta.maintainers
Date: Mon, 01 Sep 2025 15:45:08 +0000
Message-ID: <439236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439236
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Per the [package rules](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package)

> Any security-critical fast-moving package such as Chrome or Firefox (or their forks) must have at least one active committer among the maintainers. This ensures no critical fixes are delayed unnecessarily, endangering unsuspecting users.

For `microsoft-edge` this has been @ulrikstrid since its re-init in https://github.com/NixOS/nixpkgs/pull/411663.

The requirement was pointed out by @LeSuisse in https://github.com/NixOS/nixpkgs/pull/411663#pullrequestreview-2885895790 and @ulrikstrid volunteered in https://github.com/NixOS/nixpkgs/pull/411663#issuecomment-2957866342.

But since then @ulrikstrid [hasn't responded to pings or reviewed, tested and merged any of the subsequent package updates](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr%20involves%3Aulrikstrid%20-commenter%3Aulrikstrid%20-author%3Aulrikstrid%20-reviewed-by%3Aulrikstrid%20microsoft-edge%20in%3Atitle%20). Instead, the maintainer team relied on various random committers (mostly @Aleksanaa, but also @pyrox0, @wolfgangwalther and most recently @isabelroses) to merge.

I therefore conclude that he is a maintainer in name only, which violates the spirit of the rules we agreed upon.

The remediation would be for @ulrikstrid to take an active role in microsoft-edge maintenance, or for the rest of the maintainers to find another committer to tend to this package. 

### Notify maintainers

@Daholli 
@maeve-oake 
@leleuvilela 
@Bricklou 
@jonhermansen 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/439236
