From: "VlaDexa" <VlaDexa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vesktop: patch failure on withSystemVencord option
Date: Thu, 30 Oct 2025 10:30:11 +0000
Message-ID: <456967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456967
X-GitHub-Login: VlaDexa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Included patch fails to apply when withSystemVencord option is set.

### Steps to reproduce

nix build --impure --expr "let pkgs = import <nixpkgs> {}; in pkgs.vesktop.override {withSystemVencord = true;}"

### Expected behaviour

The package to successfully build

### Screenshots

_No response_

### Relevant log output
```console
Running phase: unpackPhase
unpacking source archive /nix/store/gvnr4f9zm8mqdg3anldzvaaxqy3mrf78-source
source root is source
Running phase: patchPhase
applying patch /nix/store/d1hchf22ds1k1cv757q81j4261ikq2vh-fix_read_only_settings.patch
patching file src/main/settings.ts
Hunk #1 succeeded at 27 (offset 1 line).
applying patch /nix/store/5qwcjxb5z9qv8h4kgvcyfsgi5hjfam41-use_system_vencord.patch
patching file src/main/constants.ts
Hunk #1 FAILED at 49.
1 out of 1 hunk FAILED -- saving rejects to file src/main/constants.ts.rej
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.5, NixOS, 25.11 (Xantusia), 25.11.20251025.6a08e6b-patched`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/p6gvrb36n5dh0cdg6d77rkpapy5kc0gq-source`

### Notify maintainers

@getchoo @Scrumplex @vgskye @pluiedev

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
GitHub: https://github.com/NixOS/nixpkgs/issues/456967
