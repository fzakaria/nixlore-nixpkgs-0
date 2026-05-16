From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: m32edit
Date: Sat, 16 May 2026 16:20:03 +0000
Message-ID: <521002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/521002
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

build m32edit

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
trying https://cdn.mediavalet.com/aunsw/musictribe/Yd1JkAyxqUeqIxoRM0lWWw/uwBe453FiEKSpqZzdjvYpQ/Original/M32-Edit_LINUX_4.4.1.tar.gz
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
                                 Dload  Upload  Total   Spent   Left   Speed
  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 500
Warning: Problem : HTTP error. Will retry in 1 second. 3 retries left.
  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 500
Warning: Problem : HTTP error. Will retry in 2 seconds. 2 retries left.
  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 500
Warning: Problem : HTTP error. Will retry in 4 seconds. 1 retry left.
  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 500
error: cannot download M32-Edit_LINUX_4.4.1.tar.gz from any mirror
error: builder for '/nix/store/ajp7f2ha10nb9f6qqd710xm8zyzk8pv8-M32-Edit_LINUX_4.4.1.tar.gz.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/axr6dvxgiqm9gp14x234hn2rni4rq574-m32-edit-4.4.1.drv' failed to build
@@@ [FAIL] @@@
```

### Additional context

the upstream source url is gone, homepage url aswell, so idk how to find the software
other repos on repology also don't have any more uptodate urls https://repology.org/project/m32-edit/information

url for `x32edit` is also dead, but hydra had this cached before it went out

### System metadata

irrelevant

### Notify maintainers

@magnetophon 

recent package updates also done by by @noblepayne @ck3d 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/521002
