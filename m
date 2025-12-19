From: "dcecile" <dcecile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: git-cliff: disable update-informer feature by default
Date: Fri, 19 Dec 2025 15:34:22 +0000
Message-ID: <472421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472421
X-GitHub-Login: dcecile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

The update-informer feature forces a version check against a server on every startup

This isn't relevant in Nix environments

### Steps to reproduce

nix-shell -p git-cliff --run "strings \$(which git-cliff) | grep update-informer"

### Expected behaviour

No version check

### Screenshots

_No response_

### Relevant log output

```console
> nix-shell -p git-cliff --run "strings \$(which git-cliff) | grep update-informer"
kMGTPEZYKiMiGiTiPiEiZiYiInputupdate-informer-rsUnable to find cache directory-https://crates.io/api/v1/cratesstruct Responsestruct VersionResponsevmethoduriResolve: ureq::unversioned::resolverResolve with timeout (): Resolved: fatal runtime error: thread local panicked on drop, aborting
```

### Additional context

https://github.com/orhun/git-cliff/issues/69#issuecomment-1081762902

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.88-08507-gc5e3cc23fa55, Debian GNU/Linux, 12 (bookworm), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.14.0) 2.32.4`
 - nixpkgs: `/nix/store/sxx303my1hxx6zrbcrpwgjgvp9n1gd8v-source`

### Notify maintainers

 @siraben

@matthiasbeyer 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/472421
