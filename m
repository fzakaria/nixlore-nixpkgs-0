From: "JacoMalan1" <JacoMalan1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: wpsoffice
Date: Tue, 12 Aug 2025 07:32:48 +0000
Message-ID: <433016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433016
X-GitHub-Login: JacoMalan1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Steps to reproduce

Nixpkgs at revision c5f08b62ed75415439d48152c2a784e36909b1bc fails to build wpsoffice with a hash mismatch.

```
error: hash mismatch in fixed-output derivation '/nix/store/60v20gxcfkpm7iyaa123y85al1rs237k-wps-office_11.1.0.11723.XA_amd64.deb.drv':
         specified: sha256-o8njvwE/UsQpPuLyChxGAZ4euvwfuaHxs5pfUvcM7kI=
            got:    sha256-PsSTwMKSDRjUVwrHfHuuZ/ZPeU08nlnKTzSTCxeJb1c=
error: 1 dependencies of derivation '/nix/store/md0hskni3pq230jn0rws34s7jnrffbd6-wpsoffice-11.1.0.11723.drv' failed to build
```

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

Not built by Hydra

### Additional context

Querying Hydra for the package status gives a 500 Internal Server Error due to a database timeout.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.40, NixOS, 25.05 (Warbler), 25.05.20250801.59e6964`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/086lky2c6izqghqcslgwdjmgc9jkshg0-source`

### Notify maintainers

@Ninlives @Th0rgal @wineee @pokon548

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
GitHub: https://github.com/NixOS/nixpkgs/issues/433016
