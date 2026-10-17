From: "niviadev" <niviadev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xcape: nixpackages homepage link broken
Date: Sat, 17 Oct 2026 14:47:05 +0000
Message-ID: <575289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575289
X-GitHub-Login: niviadev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

going to the *Website* found in the xcape package description leads to a 404 page.

# fix
URL in
https://github.com/NixOS/nixpkgs/blob/nixos-26.05/pkgs/by-name/xc/xcape/package.nix#L49
needs to be updated.

### Steps to reproduce

1. go on https://search.nixos.org/packages?channel=26.05&query=xcape
2. click on the Homepage link
3. you will be redirected to the 404 github page https://github.com/alols/xcape

### Minimal reproducer

```nix

```

### Expected behaviour

get redirected to the correct website

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

i don't think this applies here

### Notify maintainers

@alols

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
GitHub: https://github.com/NixOS/nixpkgs/issues/575289
