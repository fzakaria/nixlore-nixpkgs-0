From: "deng232" <deng232@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_zed-editor_1.3.5_=E2=86=92_zed-editor_1.4.4?=
Date: Mon, 01 Jun 2026 00:16:01 +0000
Message-ID: <526556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526556
X-GitHub-Login: deng232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Package name

zed-editor

### Upstream version

1.4.4

### Nixpkgs version

1.3.5

### Changelog

https://zed.dev/releases/stable

### Additional context

with bumping the version to 1.4.4 and update the hash; I'm able to compile the package using debug flag and reach install phase, but I can't compile the release version. 
https://github.com/deng232/nixpkgs/tree/zed-1.4.4/pkgs/by-name/ze/zed-editor/log
I'm not sure exact reason for the failure, codex identify it as oom/killer issue, and compile indeed capable of crashing my computer if not setting the cgroup limit. 
https://github.com/deng232/nixpkgs/tree/zed-1.4.4/pkgs/by-name/ze/zed-editor/build.sh




### Notify maintainers

@GaetanLepage @niklaskorz @mjm @schembriaiden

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
GitHub: https://github.com/NixOS/nixpkgs/issues/526556
