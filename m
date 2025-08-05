From: "SlimG" <SlimG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_jami_20241031.0_=E2=86=92_20250718.0?=
Date: Tue, 05 Aug 2025 15:23:32 +0000
Message-ID: <431204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431204
X-GitHub-Login: SlimG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Package name

jami

### Upstream version

2025.07.18

### Nixpkgs version

20250718.0

### Changelog

_No response_

### Additional context

jami 20241031.0 will not allow me to create a new account. According to various sources on the internet, this is due to it being outdated.

I installed jami 20250718.0 from unstable, but get an errormessage saying it's missing libZXing.so.3

`jami: error while loading shared libraries: libZXing.so.3: cannot open shared object file: No such file or directory`

I tried adding each of the following packages to remediate that issue without success:
- python313Packages.zxing-cpp
- python312Packages.zxing-cpp
- kdePackages.zxing-cpp

I'm not skilled enough with NixOS to resolve this issue myself, so I'm throwing in the towel and hoping for someone more skilled to update the package.

### Notify maintainers

@linsui 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/431204
