From: "libewa" <libewa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pay-respects: optional dependency on either nix-search-cli or a working nix-index
Date: Mon, 20 Oct 2025 07:56:45 +0000
Message-ID: <453776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453776
X-GitHub-Login: libewa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

`pay-respects` includes a command-not-found script. This functionality relies on either `nix-index` or `nix-search-cli` to find the package providing a command. If neither are installed, pay-respects will only fix typos and ask the user to install one of these utilities.

### Steps to reproduce

1. Install pay-respects, for example using the [home-manager module](https://home-manager-options.extranix.com/?query=pay-respects&release=release-25.05)
2. Run a command which is not installed
3. (If installed w/o shell hook): Run the `f` script.
4. Observe.

### Expected behaviour

pay-respects lists packages providing the missing command

### Screenshots

Expected behavior:

https://github.com/user-attachments/assets/dadcb307-b45d-4315-bb14-eb25fb461e15

Actual behavior:

https://github.com/user-attachments/assets/36e97d1b-d560-4252-b8a6-3c1b75d20407

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.51, NixOS, 25.11 (Xantusia), 25.11.20251009.0b4defa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/3mpwmcgcjld1jxr5r0allm3c0qkxvcfx-source`

### Notify maintainers

@SigmaSquadron
@faukah
@ALameLlama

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
GitHub: https://github.com/NixOS/nixpkgs/issues/453776
