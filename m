From: "DerRockWolf" <DerRockWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fish: Some completions are broken since 4.2.0
Date: Sat, 15 Nov 2025 19:51:09 +0000
Message-ID: <462025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462025
X-GitHub-Login: DerRockWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Since fish `4.2.0` many command completions that were working before aren't working anymore.

The commands I've noticed it with: `git` and `make`

I think this is caused by the fish itself as it works again if I just use a different fish version/package without touching the rest of my configuration.

It works with fe9e07b2b565a8dee42e30eaff3e3606f6aefd6a (`4.1.2`):
`nix shell github:nixos/nixpkgs/fe9e07b2b565a8dee42e30eaff3e3606f6aefd6a#fish`

And it still happens on the latest master 7802ae5613c448de9fa199fe5e2af858e22bfe55

### Steps to reproduce

Type `git ` and press tab.
Observe that fish doesn't show any completions (such as `add`, `am`, `apply`, ...).
Instead it does the default "directory / files" completion (where you can select directories and files in the current dir)

### Expected behaviour

Completions work like before.

### Screenshots

With fish `4.2.1`:

https://github.com/user-attachments/assets/d6ef3cf8-6dac-4be8-b44d-c00d2e31acc5

With fish `4.1.2`:

https://github.com/user-attachments/assets/7557251c-e247-426e-bbd0-2d8527451b0a

### Additional context

Might be related to https://github.com/NixOS/nixpkgs/pull/461265

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.57, NixOS, 25.11 (Xantusia), 25.11.20251112.c5ae371`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3

### Notify maintainers

@adamcstephens @cole-h @winterqt @SigmaSquadron @R-VdP @lonerOrz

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
GitHub: https://github.com/NixOS/nixpkgs/issues/462025
