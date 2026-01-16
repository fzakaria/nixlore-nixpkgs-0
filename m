From: "snoweuph" <snoweuph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Backport_to_Stable:_opencloud_3.7.0_=E2=86=92_4.1.0?=
Date: Fri, 16 Jan 2026 19:23:25 +0000
Message-ID: <480792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480792
X-GitHub-Login: snoweuph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Package name

opencloud

### Version in unstable

4.1.0

### Version in stable

3.7.0

### Reasoning for backport

Since `3.7.0` quite some dependency update, bugfixes and security fixes came out:
<https://github.com/opencloud-eu/opencloud/releases>

chore(deps): bump mdast-util-to-hast to 13.2.1 (security) [https://github.com/opencloud-eu/web/pull/1692]
chore: bump sub-dependencies that cause vulnerability alerts [https://github.com/opencloud-eu/web/pull/1653]

also `3.7.0` is a rolling release according to openclouds own docs and EOL since 2026
<https://docs.opencloud.eu/docs/admin/resources/lifecycle#release-types>

`4.0.1` is the latest production release. `4.1.0` is also roling

### Notify maintainers

@christoph-heiss
@K900

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this backport does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+in%3Atitle+backport).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+port+to+stable%22+).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/480792
