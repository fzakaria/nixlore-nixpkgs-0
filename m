From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: hopper
Date: Sun, 17 Aug 2025 10:04:15 +0000
Message-ID: <434435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434435
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

a111590ebdb2527f2b74ce7df0019cf7ef9792ec

### Introduction

Unable to download `src`:

```console
Hopper-v4-5.18.0-Linux-demo.pkg.tar.xz> trying https://www.hopperapp.com/downloader/hopperv4/Hopper-v4-5.18.0-Linux-demo.pkg.tar.xz
Hopper-v4-5.18.0-Linux-demo.pkg.tar.xz>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
Hopper-v4-5.18.0-Linux-demo.pkg.tar.xz>                                  Dload  Upload   Total   Spent    Left  Speed
Hopper-v4-5.18.0-Linux-demo.pkg.tar.xz>   0     0    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
Hopper-v4-5.18.0-Linux-demo.pkg.tar.xz> curl: (22) The requested URL returned error: 404
```

### Steps to reproduce

Execute the following command:

```sh
nix build -f . hopper
```


### Can Hydra reproduce this build failure?

This is an unfree package not build on Hydra.

### Notify maintainers

@Enteee 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%226.topic%3A+reproducible+builds%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/434435
