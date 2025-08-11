From: "AntonLydike" <AntonLydike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plausible: Missing release/COOKIE crashes plausible cli
Date: Mon, 11 Aug 2025 08:36:29 +0000
Message-ID: <432747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432747
X-GitHub-Login: AntonLydike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

When running the `plausible` command (either after setting `service.plausible.enable = true` or installing the `plausible` package), the command exits with status code 1 printing:

```
cat: /nix/store/ng9n4wxd93mi5ppphnnvyxgnmjimpvvv-plausible-2.1.5/releases/COOKIE: No such file or directory
```

### Steps to reproduce

`nix-shell -p plausible --run plausible`

### Expected behaviour

The `plausible` cli should not exit with status code 1

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.35, NixOS, 25.05 (Warbler), 25.05.808020.c5f08b62ed75`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-25.05, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/store/i3lripzw77x80yrbmdcf22sdfn13jfn1-nixos-25.05/nixos`
```

### Notify maintainers

@xanderio @blitz @snue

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
GitHub: https://github.com/NixOS/nixpkgs/issues/432747
