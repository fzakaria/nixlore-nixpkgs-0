From: "stupid-stove" <stupid-stove@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rpi-imager
Date: Wed, 05 Nov 2025 19:36:09 +0000
Message-ID: <458908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458908
X-GitHub-Login: stupid-stove
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Steps to reproduce

Have rpi-imager in environment.systemPackages in configuration.nix and run `sudo nixos-rebuild switch`.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
I'm new to NixOS and have never interacted with Hydra, so I don't know exactly which logs are required. If I understand correctly, the build failed there too.
```

### Additional context

Might be related to https://github.com/NixOS/nixpkgs/issues/454826. But the problem is on stable now.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.5, NixOS, 25.05 (Warbler), 25.05.812378.ca534a76c4af`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/336495hsm5h0s524xqsr455rwb50ingc-nixos-25.05/nixos`


### Notify maintainers

@ymarkus @anthonyroussel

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
GitHub: https://github.com/NixOS/nixpkgs/issues/458908
