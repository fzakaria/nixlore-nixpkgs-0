From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: amrwb
Date: Sat, 04 Oct 2025 05:23:44 +0000
Message-ID: <448447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448447
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

`NIXPKGS_ALLOW_UNFREE=1 nix-build -A amrwb`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

no, it's a unfree package

### Relevant log output

```console
these 2 derivations will be built:
  /nix/store/5pgrlr91byvk25dryhr8bi4v8mwck4nk-amrwb-11.0.0.0.tar.bz2.drv
  /nix/store/q71z799xg20agw6v3xz4kndikg2vazb1-amrwb-11.0.0.0.drv
building '/nix/store/5pgrlr91byvk25dryhr8bi4v8mwck4nk-amrwb-11.0.0.0.tar.bz2.drv'...

trying http://www.penguin.cz/~utx/ftp/amr/amrwb-11.0.0.0.tar.bz2
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:--  0:00:03 --:--:--     0
curl: (7) Failed to connect to www.penguin.cz port 80 after 3040 ms: Could not connect to server
Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
  0     0    0     0    0     0      0      0 --:--:--  0:00:03 --:--:--     0
curl: (7) Failed to connect to www.penguin.cz port 80 after 3030 ms: Could not connect to server
Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries 
Warning: left.
  0     0    0     0    0     0      0      0 --:--:--  0:00:03 --:--:--     0
curl: (7) Failed to connect to www.penguin.cz port 80 after 3029 ms: Could not connect to server
Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
  0     0    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
curl: (7) Failed to connect to www.penguin.cz port 80 after 1603 ms: Could not connect to server
error: cannot download amrwb-11.0.0.0.tar.bz2 from any mirror
error: builder for '/nix/store/5pgrlr91byvk25dryhr8bi4v8mwck4nk-amrwb-11.0.0.0.tar.bz2.drv' failed with exit code 1;
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.4, NixOS, 25.11 (Xantusia), 25.11.20250902.d0fc308`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/8vfhnwmmzqqzy97q9c5m4bzyaqqf63zy-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/448447
