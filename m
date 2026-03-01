From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: oathkeeper: `oathkeeper version` missing build information
Date: Sun, 01 Mar 2026 02:20:32 +0000
Message-ID: <495394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495394
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

`oathkeeper version` does not return any useful information about the binary

### Steps to reproduce

1. `nix-shell -p oathkeeper`
2. `oathkeeper version`

### Expected behaviour

Should return appropriate values for `Version` and `Git Hash`

### Screenshots

_No response_

### Relevant log output

```console
❯ nix-shell -p oathkeeper
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
this path will be fetched (9.74 MiB download, 40.12 MiB unpacked):
  /nix/store/n68q2acj3s3q9cj1jmp2fwrg9irzx03w-oathkeeper-0.40.9
copying path '/nix/store/n68q2acj3s3q9cj1jmp2fwrg9irzx03w-oathkeeper-0.40.9' from 'https://cache.nixos.org'...

[nix-shell:~/Developer]$ oathkeeper version
Version:    master
Git Hash:   undefined
Build Time: undefined
```

### Additional context

_No response_

### System metadata

```
❯ nix-shell -p nix-info --run "nix-info -m"
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.3.0, macOS 26.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/wzcf74b2g5c3qfg4rcswcz28ngiwzzp0-source`
```

### Notify maintainers

@camcalaquian

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/495394
