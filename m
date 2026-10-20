From: "neilg" <neilg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python314Packages.show-in-file-manager
Date: Tue, 20 Oct 2026 11:12:32 +0000
Message-ID: <576348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576348
X-GitHub-Login: neilg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

```
nix build github:NixOS/nixpkgs/nixos-unstable#python314Packages.show-in-file-manager
```



### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/349585954

### Relevant log output

```console
trying https://pypi.io/packages/source/s/show-in-file-manager/show-in-file-manager-1.1.6.tar.gz
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
                                 Dload  Upload  Total   Spent   Left   Speed

  0      0   0      0   0      0      0      0                              0
100    122 100    122   0      0    979      0                              0
100    122 100    122   0      0    979      0                              0

  0      0   0      0   0      0      0      0                              0
100    300 100    300   0      0    820      0                              0
100    300 100    300   0      0    820      0                              0

  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Retrying in 1 second. 3 retries left.

  0      0   0      0   0      0      0      0                              0
100    122 100    122   0      0   5480      0                              0
100    122 100    122   0      0   5473      0                              0

  0      0   0      0   0      0      0      0                              0
100    300 100    300   0      0   6504      0                              0
100    300 100    300   0      0   6500      0                              0

  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Retrying in 2 seconds. 2 retries left.

  0      0   0      0   0      0      0      0                              0
100    122 100    122   0      0   4625      0                              0
100    122 100    122   0      0   4622      0                              0

  0      0   0      0   0      0      0      0                              0
100    300 100    300   0      0   5516      0                              0
100    300 100    300   0      0   5515      0                              0

  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Retrying in 4 seconds. 1 retry left.

  0      0   0      0   0      0      0      0                              0
100    122 100    122   0      0   4338      0                              0
100    122 100    122   0      0   4331      0                              0

  0      0   0      0   0      0      0      0                              0
100    300 100    300   0      0   5038      0                              0
100    300 100    300   0      0   5034      0                              0

  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 404
error: cannot download show-in-file-manager-1.1.6.tar.gz from any mirror
```

### Additional context

I think that the upstream has changed from `show-in-file-manager-1.1.6.tar.gz` to `show_in_file_manager-1.1.6.tar.gz`. This is also causing `rapid-photo-downloader` to fail.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.10, NixOS, 26.11 (Zokor), 26.11.20261015.fe13242`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/2g1ydkkflg5kl8hb1f8js0s0p9v4gl53-source`


### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/576348
