From: "qxrein" <qxrein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: C3C: hash mismatched
Date: Sat, 13 Sep 2025 12:36:59 +0000
Message-ID: <442610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442610
X-GitHub-Login: qxrein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

```
error: hash mismatch in fixed-output derivation '/nix/store/fh2z82d3qiddpnx78pnxyjl5g5br0vbc-source.drv':
         specified: sha256-LIwav9ZvNRn4tGh+MGEhimSIKROU3H+R1pc3oyGDb18=
            got:    sha256-4bV8KI1NgyxNIt/BIQLcnnuzKmAqpru6l8LAAB2hBnA=
error: 1 dependencies of derivation '/nix/store/2pb839p40qqm1sl5vj8dlzgcnlz7mlld-c3c-0.7.4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/72fqwqhd88wzb46vyl4801d5lrk4jzi9-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jbybskwq4b6x26ay43r07xfdf8walpdy-nixos-system-nixos-25.11.20250910.ab0f360.drv' failed to build
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/etc/nixos#nixosConfigurations."nixos".config.system.build.toplevel' --no-link' returned non-zero exit status 1.

```


I want this to be merged ASAP https://github.com/NixOS/nixpkgs/pull/440521

### Steps to reproduce

rebuild c3c

### Expected behaviour

it needs a proper hash

### Screenshots

_No response_

### Relevant log output


### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.38, NixOS, 25.11 (Xantusia), 25.11.20250716.6e98748`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos, nixpkgs, unstable"`
 - nixpkgs: `/nix/store/kywfkiza8cbidyllz628z4ixj5c9s4f5-nixpkgs/nixpkgs
```

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/442610
