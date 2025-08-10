From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/ghostunnel: Documentation rendering bug
Date: Sun, 10 Aug 2025 15:25:31 +0000
Message-ID: <432550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432550
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug
```
$ man configuration.nix
OPTIONS
       You can use the following options in configuration.nix.

       <imports = [ pkgs.ghostunnel.services.default ]>
           This is a modular service[1], which can be imported into a NixOS configuration using the ‘system.services’[2] option.

           Type: submodule

           Declared by:
               <nixpkgs/nixos/modules/misc/documentation/modular-services.nix:21>

            1. https://nixos.org/manual/nixos/unstable/#modular-services
            2. https://search.nixos.org/options?channel=unstable&show=system.services&query=modular+service

       <imports = [ pkgs.ghostunnel.services.default ]>.ghostunnel.package
           Package to use for ghostunnel

           Type: package

           Declared by:
               <nixpkgs/pkgs/by-name/gh/ghostunnel/service.nix>
```
### Steps to reproduce
```
man configuration.nix
```
### Expected behaviour

Isn't broken

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

NixOS

### Notify maintainers

@roberth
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
GitHub: https://github.com/NixOS/nixpkgs/issues/432550
