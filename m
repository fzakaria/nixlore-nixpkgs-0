From: "cgahr" <cgahr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chafa: webp format missing
Date: Wed, 14 Oct 2026 16:43:14 +0000
Message-ID: <574058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574058
X-GitHub-Login: cgahr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

The `webp` format is missing from loaders on nixos. 

As far as I can tell from a [discussion](https://github.com/hpjansson/chafa/issues/101) in the chafa repo, webp should be supported.
As far as I can tell from previous [issues](https://github.com/NixOS/nixpkgs/pull/369630), webp has been supported in the past.

I'm not sure if this is a problem from my side due to my terminal emulator but I tested it on both `foot` and `alacritty` and the issue persists.

### Steps to reproduce

```sh
$ nix-shell -p chafa --run chafa --version
Chafa version 1.18.2

Loaders:  AVIF GIF JPEG JXL PNG QOI SVG TIFF XWD
Features: mmx sse4.1 popcnt avx2
Applying: mmx sse4.1 popcnt avx2

Copyright (C) 2018-2025 Hans Petter Jansson et al.
Incl. libnsgif copyright (C) 2004 Richard Wilson, copyright (C) 2008 Sean Fox
Incl. LodePNG copyright (C) 2005-2018 Lode Vandevenne
Incl. QOI decoder copyright (C) 2021 Dominic Szablewski

This is free software; see the source for copying conditions. There is NO
warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
```
webp is missing from loaders.

### Minimal reproducer

```nix

```

### Expected behaviour

`chafa --version` should contain the line
```
...
Loaders:  AVIF GIF JPEG JXL PNG QOI SVG TIFF WebP XWD
...
```

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.8, NixOS, 26.05 (Yarara), 26.05.11045.774debe7a0d1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/csk881ggvmifg4qf1cal0r1ffflbmlhp-source`

### Notify maintainers

@Prince213 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/574058
