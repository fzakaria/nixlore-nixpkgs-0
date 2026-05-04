From: "boredsquirrel" <boredsquirrel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_torrent7z_1.3_=E2=86=92_REMOVE?=
Date: Mon, 04 May 2026 15:58:43 +0000
Message-ID: <516555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516555
X-GitHub-Login: boredsquirrel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Package name

torrent7z

### Upstream version

1.3

### Nixpkgs version

1.3

### Changelog

_No response_

### Additional context

The fork has not had an update in 5 years and is apparently based on p7zip 4.65 [from 2009](https://sourceforge.net/projects/p7zip/files/p7zip/4.65/)!

A few high severity RCEs in p7zip since then:

CVE-2015-1038
CVE-2016-2334/2335
CVE-2017-17969
CVE-2018-5996

the regular p7zip can remove variables based on time and other factors, and produce hash-compatible archives:

```
7z a -mtm=off -mtc=off -mta=off -mhe=off archive.7z files/
```

To confirm this:
1. create an archive
2. use the "touch" command to change the timestamp on the input file(s)
3. create a second archive
4. compare hashes

### Notify maintainers

@quantenzitrone @cirno-999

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
GitHub: https://github.com/NixOS/nixpkgs/issues/516555
