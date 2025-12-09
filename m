From: "l-raider" <l-raider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unigine-superposition: error: hash mismatch in fixed-output derivation
Date: Tue, 09 Dec 2025 16:13:13 +0000
Message-ID: <469329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469329
X-GitHub-Login: l-raider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

```
error: hash mismatch in fixed-output derivation '/nix/store/rcjx5dqy4i9fdkb792wx37fq75cm000g-Unigine_Superposition-1.1.run.drv':
         specified: sha256-zZ634FUbLggErgMn3OfnH0MF8eDcjeD6vshdkc6nH4o=
            got:    sha256-dJThxzv1nvIWFRPV1cudm/+9hHmSnUl2rFO2lV3lgPg=
error: Cannot build '/nix/store/2fszx8lr11zyfapnpvf838dfnn6qrig2-unigine-superposition-1.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/nj1plr32i4h0phphddxxxj1301bp39zz-unigine-superposition-1.1
error: Cannot build '/nix/store/bs2hp3c5acmc87bphwy80vvmijlsjaq7-unigine-superposition-1.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/0z2ha3akvjpg4g7hyi22xm6jam3cm4xn-unigine-superposition-1.1
```

### Steps to reproduce

nix-shell -p unigine-superposition

### Expected behaviour

Being able to launch the program

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

nix-shell -p nix-info --run "nix-info -m"
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.60, NixOS, 25.11 (Xantusia), 25.11.746.1aab89277eb2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/p1ivfzb0j133y891ak0vg998g7lhlb0n-nixos-25.11/nixos`
```

### Notify maintainers

"This package has no maintainers"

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
GitHub: https://github.com/NixOS/nixpkgs/issues/469329
