From: "jack5github" <jack5github@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_outfox_0.5.0-pre043_=E2=86=92_0.5.0-pre-043-Fin?= =?utf-8?q?al?=
Date: Fri, 03 Jul 2026 11:13:25 +0000
Message-ID: <538091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538091
X-GitHub-Login: jack5github
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Package name

outfox

### Upstream version

0.5.0-pre-043-Final

### Nixpkgs version

0.5.0-pre043

### Changelog

https://projectoutfox.com/releases/0.5.0-pre-043-Final

### Additional context

In addition to updating the version number and download locations, please remove the `patchPhase` instructions from the Nix script for the following reasons:
- Project Outfox's behaviour has changed too much from baseline StepMania, and attempting to enforce StepMania's folder structure is bad practice in the long term.
- It is only partially possible to synchronise the NixOS version of Project Outfox with those on other Linux distributions when using Syncthing. All appearance-related changes cannot be synchronised because of the changed folder structure.
- Future updates to Project Outfox are planned, which (according to the development team on Discord) will break the game if the folder structure remains as it is currently implemented.

### Notify maintainers

@Maxwell-lt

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
GitHub: https://github.com/NixOS/nixpkgs/issues/538091
