From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: authelia: build error due to hash mismatch
Date: Thu, 08 Oct 2026 16:13:23 +0000
Message-ID: <571789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571789
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The authelia package does not build anymore due to a hash mismatch.

### Steps to reproduce

Try to build the authelia package on the master branch

### Expected behaviour

The package builds

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

The hash is different from the one in the PR (#568805), which worked fine.

There are now different hashes between the x86_64 and aarch64 platforms (see [this comment](https://github.com/NixOS/nixpkgs/pull/568805#issuecomment-6063032125)).

The commit 131fd4043578a11a972ac8a02676ecbc48a9c2cd (the PR commit) is working fine.
The commit 314a3a347b2d3220148bd49be89b5d928225acce (the merged commit) has the hash mismatch.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.9, NixOS, 26.11 (Zokor), 26.11.20261006.151fa4e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `""`
 - nixpkgs: `/nix/store/j6rcqixqgga93i5h9imw50l1xaqx0pn0-source`

### Notify maintainers

@nicomem (me)
@06kellyjac 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/571789
