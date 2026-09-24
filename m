From: "alexeyabel" <alexeyabel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Backport_to_Stable:_nextcloud-notify=5Fpush_1.3.3_=E2=86=92_1.4?= =?utf-8?q?.1?=
Date: Thu, 24 Sep 2026 14:40:56 +0000
Message-ID: <566532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/566532
X-GitHub-Login: alexeyabel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Package name

nextcloud-notify_push

### Version in unstable

1.4.1

### Version in stable

1.3.3

### Reasoning for backport
stable already contains Nextcloud 35, but nextcloud-notify_push 1.3.3 (latest in stable)
only supports Nextcloud through version 34.

Consequently, upgrading `services.nextcloud.package` to `nextcloud35`  while
`services.nextcloud.notify_push.enable` is true causes
nextcloud-setup.service to fail because nextcloud-notify_push is incompatible.

unstable already contains nextcloud-notify_push 1.4.1. The 1.4
release added Nextcloud 35 compatibility, so this is a backward-compatible
minor update that restores compatibility between packages already available
in the stable release.


### Notify maintainers

@helsinki-Jo 
@dasJ
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this backport does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+in%3Atitle+backport).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+port+to+stable%22+).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/566532
