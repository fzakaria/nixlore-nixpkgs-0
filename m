From: "marienz" <marienz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Backport_to_Stable:_comma_1.9.0_=E2=86=92_2.2.0?=
Date: Thu, 24 Jul 2025 14:20:07 +0000
Message-ID: <428073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428073
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Package name

comma

### Version in unstable

2.2.0

### Version in stable

1.9.0

### Reasoning for backport

In nix-index-unwrapped 0.1.9 (which was [backported to stable](https://github.com/NixOS/nixpkgs/pull/426179)), nix-locate [lost its `--top-level` flag](https://github.com/nix-community/nix-index/commit/66cd6792464368d9756d0283099bb6918ce8e30a). Comma was updated to [stop passing this flag](https://github.com/nix-community/comma/pull/103), but the first release with that change is 2.2.0 which is not in stable yet.

That means comma in stable currently fails with `nix-locate failed with: error: unexpected argument '--top-level' found`.

### Notify maintainers

@Artturin 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this backport does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+in%3Atitle+backport).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+port+to+stable%22+).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/428073
