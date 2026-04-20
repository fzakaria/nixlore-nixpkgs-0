From: "573" <573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: neovim-unwrapped: fails to launch on aarch64-linux
Date: Mon, 20 Apr 2026 14:37:20 +0000
Message-ID: <511755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511755
X-GitHub-Login: 573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Starting with v0.11.7 (`nix run github:NixOS/nixpkgs/73a57bd#neovim`) neovim fails to start on my system. It does still write a log file on demand but no editor frame is spawned anymore.

### Steps to reproduce

Run `nix run github:NixOS/nixpkgs/73a57bd#neovim`.

### Expected behaviour

neovim starting with a frame.

https://github.com/user-attachments/assets/f6b9cc48-cc07-4927-8188-2d3acc378ffd

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

`nix run github:NixOS/nixpkgs/b035e3d#neovim` is the last version still running on the system.

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 5.4.274-qgki-30957850-abG991U1UESJHZB1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/aiqa5bkggpp47cjg6p17j8l9w3bmabz7-source`

### Notify maintainers

@GaetanLepage @PerchunPak @khaneliman @mrcjkb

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
GitHub: https://github.com/NixOS/nixpkgs/issues/511755
