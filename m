From: "leomeinel" <leomeinel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_linux-hardened_6.12.85_=E2=86=92_6.12.87?=
Date: Fri, 08 May 2026 23:50:07 +0000
Message-ID: <518220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518220
X-GitHub-Login: leomeinel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Package name

linux-hardened

### Upstream version

6.12.87

### Nixpkgs version

6.12.85

### Changelog

_No response_

### Additional context

https://github.com/anthraxx/linux-hardened/releases/tag/v6.12.87-hardened1

Upstream seems to already have a release for 6.12.87. i'm pretty sure that we currently still use 6.12.85 which is vulnerable to https://nvd.nist.gov/vuln/detail/CVE-2026-43284 I however wasn't sure which branch to look at.

That vulnerability is similar to copy fail and got the same score.

If no one has the time to update this, I might do this myself in ~12 hours.

Thanks for your time and for maintaining nixpkgs!

### Notify maintainers

@thoughtpolice @alyssais @K900 @Ma27 @zowoq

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
GitHub: https://github.com/NixOS/nixpkgs/issues/518220
