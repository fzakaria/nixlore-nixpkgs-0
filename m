From: "Stroopwafe1" <Stroopwafe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdePackages.full: No .desktop files generated
Date: Mon, 08 Sep 2025 07:34:14 +0000
Message-ID: <441135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441135
X-GitHub-Login: Stroopwafe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

When installing `kdePackages.full` in a `configuration.nix`, I can see on [search.nixos](https://search.nixos.org/packages?channel=25.05&show=kdePackages.full) that it provides many programs like `designer`. But none of those show up in an application launcher like Plasma's default, because the nix package doesn't build desktop files.

### Steps to reproduce

1. Add `kdePackages.full` to a `configuration.nix` user packages
2. Rebuild the system

### Expected behaviour

.desktop files to appear in `/run/current-system/sw/share/applications` or `.local/share/applications`

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I tried to look at the source of `kdePackages.full` from search.nixos but it points to [pkgs/build-support/trivial-builders](https://github.com/NixOS/nixpkgs/blob/nixos-25.05/pkgs/build-support/trivial-builders/default.nix#L80)
I am still new with Nix, but I don't think that is the correct link, because I have made some packages for myself and can read the syntax. I tried to look in the kde subfolder of nixpkgs, but didn't find a `full` default.nix.

### System metadata

```sh
~> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.93, NixOS, 24.11 (Vicuna), 24.11.20250619.d883b62`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - channels(root): `"home-manager-24.11.tar.gz, nixos-24.11"`
 - nixpkgs: `/nix/store/kr7k644p5ajrm7ycm0jxd3xr120klzjn-source`
```

### Notify maintainers

There are no maintainers listed

## Maintainers
This package has no maintainers. If you find it useful, please consider becoming a maintainer!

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
GitHub: https://github.com/NixOS/nixpkgs/issues/441135
