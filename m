From: "afwlehmann" <afwlehmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_bitbucket-cli_1.0.0_=E2=86=92_1.1.0?=
Date: Tue, 10 Nov 2026 08:46:46 +0000
Message-ID: <586002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/586002
X-GitHub-Login: afwlehmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Package name

bitbucket-cli

### Upstream version

1.1.0

### Nixpkgs version

1.0.0

### Changelog

https://github.com/swisscom/bitbucket-cli/releases/tag/v1.1.0

### Additional context

v1.1.0 (published 2026-11-08) adds the repository CRUD subcommands (`repo get/create/update/delete`) on top of 1.0.0.

The bump is trivial and verified locally: the package builds with only `version` and the `src` hash changed — `vendorHash` is unchanged (`sha256-xjCY3Ycz5Ty6jTDHNNUWYp2SP8EPhDiwO7+WJBL3lAQ=`), as no Go module dependencies changed between the two versions. `doCheck = false` stays as-is (tests hit Swisscom's live servers).

Happy to submit the version-bump PR if that is preferred.

*Transparency note (automation/AI policy): this issue was drafted with LLM assistance (opencode, GLM) and reviewed by the filing user before submission.*

### Notify maintainers

@attilaolah

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an open pull request or in Nixpkgs Unstable.
- [x] I assert that this is not a duplicate of any known issue.
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction](https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/) to [issues you find important](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/586002
