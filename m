From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: zed-editor on macos
Date: Fri, 05 Sep 2025 11:29:45 +0000
Message-ID: <440397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440397
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

nix-shell -p zed-editor

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

I don't know how to use Hydra

### Relevant log output

```console
these 3 derivations will be built:
  /nix/store/58sri8b00s517alid2lcj4721n3rxj5a-source.drv
  /nix/store/6spgka61ycwqr3f126d5y7j3qjyqfiy8-fonts.conf.drv
  /nix/store/2djvbji1n8kw9bkl0sr636hr9429zy05-zed-editor-0.202.5.drv
building '/nix/store/58sri8b00s517alid2lcj4721n3rxj5a-source.drv'...

trying https://github.com/zed-industries/zed/archive/refs/tags/v0.202.5.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 16.1M    0 16.1M    0     0  9198k      0 --:--:--  0:00:01 --:--:-- 11.8M
unpacking source archive /nix/var/nix/builds/nix-build-source.drv-0/b/download.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/58sri8b00s517alid2lcj4721n3rxj5a-source.drv':
        likely URL: https://github.com/zed-industries/zed/archive/refs/tags/v0.202.5.tar.gz
         specified: sha256-4cP6cohUZdhvr6mvIOozhg1ahEZEypCCjvAz0fjAtec=
            got:    sha256-Q7Ord+GJJcOCH/S3qNwAbzILqQiIC94qb8V+JkzQqaQ=
error: 1 dependencies of derivation '/nix/store/6spgka61ycwqr3f126d5y7j3qjyqfiy8-fonts.conf.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2djvbji1n8kw9bkl0sr636hr9429zy05-zed-editor-0.202.5.drv' failed to build
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: aarch64-darwin
Additional system types: x86_64-darwin
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/mio/.config/nix/nix.conf:/Users/mio/.nix-profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/mio/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/bs9qbkkwj35lfd876s514a0w00hw2y8l-lix-2.93.3/share`
 - nixpkgs: `/nix/store/b0vlbbvnq40yca0r0dx39092inxzlp5i-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/440397
