From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_essentia-extractor_2.1=5Fbeta2_=E2=86=92_2.1=5F?= =?utf-8?q?beta5?=
Date: Tue, 20 Jan 2026 17:46:24 +0000
Message-ID: <482020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482020
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Package name

essentia-extractor

### Upstream version

2.1_beta5

### Nixpkgs version

2.1_beta2

### Changelog

https://github.com/MTG/essentia/releases/tag/v2.1_beta5

### Additional context

The package should probably have an update script as already 2 releases will have been skipped.

```
nix-update --url https://github.com/MTG/essentia --version=unstable essentia-extractor
```

The reason while it should follow unstable is that the current version is also a beta release but the provided SVM models are already outdated. It is necessary to follow the most recent pre-release to use the pre-trained models.

For this to work the package needs to be built and we can not download the binaries from AcusticBrainz.
The AcousticBrainz project has been terminated https://blog.metabrainz.org/2022/02/16/acousticbrainz-making-a-hard-decision-to-end-the-project/
As such, we can not rely on them to provide us future binaries.


### Notify maintainers

@lovesegfault 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/482020
