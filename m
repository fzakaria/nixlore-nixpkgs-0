From: "soyouzpanda" <soyouzpanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: perlPackages.{LWP, libwwwperl}: Same package packaged twice
Date: Sat, 09 Aug 2025 19:54:12 +0000
Message-ID: <432336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432336
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

The package is packaged twice: if you import the two packages into `pkgs.perl.withPackages` it will crash.

When diffing the `/nix/store` paths, only the shebangs change.

### Steps to reproduce

Just lookup https://github.com/NixOS/nixpkgs/blob/nixos-25.05/pkgs/top-level/perl-packages.nix#L18614 and https://github.com/NixOS/nixpkgs/blob/nixos-25.05/pkgs/top-level/perl-packages.nix#L19852

### Expected behaviour

Only have one package

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

Not nedeed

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
GitHub: https://github.com/NixOS/nixpkgs/issues/432336
