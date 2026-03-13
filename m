From: "skyethepinkcat" <skyethepinkcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cataclysm-dda: Segmentation fault
Date: Fri, 13 Mar 2026 19:12:58 +0000
Message-ID: <499645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499645
X-GitHub-Login: skyethepinkcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When running cataclysm-dda, I immediately get a segmentation fault.

### Steps to reproduce

Running `nix run github:nixos/nixpkgs/nixos-unstable#cataclysm-dda` immediately results in a segmentation fault.

### Expected behaviour

The game should start without errors, or give a crash report.

### Screenshots

https://github.com/user-attachments/assets/912d38aa-1f9d-4b7b-ba5d-6bc63965ee87

### Relevant log output
```console
zsh: segmentation fault (core dumped)  nix run github:nixos/nixpkgs/nixos-unstable#cataclysm-dda
```
### Additional context

I've included in the one liner using nix run here, but I also tried the curses version, and I get the same error.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.5, NixOS, 26.05 (Yarara), 26.05.20260304.80bdc1e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/wiqh9zx6nr8wx27c1cmcqifss8xkil05-source`

### Notify maintainers

@mnacamura @DeeUnderscore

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
GitHub: https://github.com/NixOS/nixpkgs/issues/499645
