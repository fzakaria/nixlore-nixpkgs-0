From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: cgns
Date: Thu, 01 Jan 2026 21:24:43 +0000
Message-ID: <476031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476031
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

build a package with cgns dependency, in my case it's Freecad

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/318245666

### Relevant log output

```console
error: hash mismatch in fixed-output derivation '/nix/store/61zrms6g4sr6vm9ld0vjbgv0k8la08k6-source.drv':
         specified: sha256-9i44GJesbZ2kV+ZSpYPYEhH873W8DxD1/aYzD19eAJ8=
            got:    sha256-0cZtq8nVAHAubHD6IDofnh8N7xiNHQkbhXR5OpdhPQU=
error: Cannot build '/nix/store/k0kmc1hgp45rmq9krxrca04z8ynkh5q8-cgns-4.5.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/j7xh26841rjrz270ddvdfqgiqxgl58rx-cgns-4.5.1
error: Cannot build '/nix/store/4m2sd68m1r4ncas0hd6389d3skai7blj-vtk-9.5.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/wwzcafv92g7ny6w56xsh3chw9b4zsnxh-vtk-9.5.2
error: Cannot build '/nix/store/g87r394n2724pxhwn12g89ghpfj5124g-freecad-1.0.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/0nwciiwfq38a6fmr637zfml22a5l2zkb-freecad-1.0.2
error: Cannot build '/nix/store/mm06w7gnaikvrq0bp8jx44mdbjc6ch8d-home-manager-path.drv'.
       Reason: 4 dependencies failed.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2, NixOS, 25.11 (Xantusia), 25.11.20251229.89dbf01`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/rv4z0vd7v0pkadinxd1c1xmd4b850ldr-source`

### Notify maintainers

@qbisi 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/476031
