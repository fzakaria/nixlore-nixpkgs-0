From: "BelgianDev" <BelgianDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/prometheus: Allow to change the stateDir outside of /var/lib
Date: Sun, 05 Oct 2025 17:54:46 +0000
Message-ID: <448916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448916
X-GitHub-Login: BelgianDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Currently the Prometheus module only allows to be set in a directory inside of /var/lib, this makes it impossible to put the prometheus on secondary drives or RAIDs unless these a mounted or symlinked inside of /var/lib



### Steps to reproduce

- Setup a simple promotheus configuration
- Setup a new directory in which you want the promotheus data directory to be, outside of the /var/lib directory
- Try to set it as the param for `stateDir`
- Rebuild
- See that it tries to find that directory inside of /var/lib/

### Expected behaviour

That the /var/lib/ wouldn't be appended to my stateDIr input to allow me to set it up in my directory outside of /var/lib.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.41, NixOS, 25.05 (Warbler), 25.05.20250811.ddae11e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/jc20fn62lhbsjmhji3pjji3dq7n73m3k-source`

### Notify maintainers

@fpletz @WilliButz @Frostman

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/448916
