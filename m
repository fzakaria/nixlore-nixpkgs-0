From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_ferretdb_1.24.0_=E2=86=92_2.5.0?=
Date: Sun, 24 Aug 2025 14:24:15 +0000
Message-ID: <436486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436486
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Package name

ferretdb

### Upstream version

2.5.0

### Nixpkgs version

1.24.0

### Changelog

https://github.com/FerretDB/FerretDB/blob/main/CHANGELOG.md

### Additional context

v2.0.0 was released 2025-03-05

https://docs.ferretdb.io/migration/migrating-from-v1/#major-differences

The biggest change:

> Unlike v1.x that provides options for PostgreSQL and SQLite as backend, FerretDB v2.x requires a PostgreSQL with DocumentDB extension as the backend, which provides much better compatibility and performance.

From what I can tell we don't package the DocumentDB extension for PostgreSQL so that'd be an additional blocker.


I've not managed to find any support plans or End of Life date for v1. Might be worth asking upstream so we can make an informed decision whether we drop v1 now or keep it as `ferretdb_1` for the time being.



### Notify maintainers

@dit7ya @noisersup @JulienMalka

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/436486
