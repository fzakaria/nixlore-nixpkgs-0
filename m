From: "Kommynct" <Kommynct@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: subliminal
Date: Thu, 28 Aug 2025 19:24:38 +0000
Message-ID: <437998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437998
X-GitHub-Login: Kommynct
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

error: builder for '/nix/store/6ag351b25183yhnfxy17mi3x4ad0ifmh-python3.13-subliminal-2.3.2.drv' failed with exit code 1

just try to install

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

https://hydra.nixos.org/search?query=subliminal

### Relevant log output

```console
error: builder for '/nix/store/6ag351b25183yhnfxy17mi3x4ad0ifmh-python3.13-subliminal-2.3.2.drv' failed with exit code 1
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.1-zen1, NixOS, 25.11 (Xantusia), 25.11pre847877.f937f8ecd1c7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/nix/store/78ik1d8v99acd9jfvq4yz3lhcfgbqvyy-nixpkgs/nixpkgs`



### Notify maintainers


@doronbehar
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
GitHub: https://github.com/NixOS/nixpkgs/issues/437998
