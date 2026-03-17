From: "Kladki" <Kladki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: distrobox: version mismatch in sub-commands
Date: Tue, 17 Mar 2026 11:15:46 +0000
Message-ID: <500701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500701
X-GitHub-Login: Kladki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When trying to run `distrobox enter <container>`, I get the following error:
```
$ distrobox enter alpine
Error: unable to start container "72fac6da944542e16768297570343d9902158fbd5b63f450852a9baf7b1e3a50": crun: cannot stat `/nix/store/5xmvdwa7cyaq2n5psqw98k8prv6hxdrr-distrobox-1.8.2.2/bin/distrobox-init`: No such file or directory: OCI runtime attempted to invoke a command that was not found
```
Despite the version of distrobox being `1.8.2.4`, not `1.8.2.2`:
```
$ distrobox --version
distrobox: 1.8.2.4
```
### Steps to reproduce

1. Create a distrobox container: `distrobox create -i alpine:latest --name alpine`
2. Attempt to enter the container: `distrobox enter alpine`
3. See issue.

### Expected behaviour

To be able to enter the image, instead of having the above error.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.8, NixOS, 26.05 (Yarara), 26.05.20260316.5b2c2d8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/cncbwybi5fswwjkg9c76cgwm0bh6wsr9-source`

### Notify maintainers

No one, apparently.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/500701
