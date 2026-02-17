From: "kilofox" <kilofox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: obsidian: unable to use cli
Date: Tue, 17 Feb 2026 23:11:03 +0000
Message-ID: <491542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491542
X-GitHub-Login: kilofox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Obsidian recently introduced [an official CLI](https://help.obsidian.md/cli). It is currently only available in the early access version and has to enabled via the settings. But it doesn't seem to work properly on NixOS currently.

### Steps to reproduce

1. Install the latest early access version of Obsidian
2. Go to _General_ and enable _Command line interface_ at the very bottom of the settings window
3. Click _Register_ in the modal that comes up
4. Observe the error

### Expected behaviour

No error, obsidian cli working

### Screenshots

https://github.com/user-attachments/assets/9c8f0530-50b9-4f48-8ea0-cfc0dc8d4b02

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.0-cachyos-lto, NixOS, 25.11 (Xantusia), 25.11.20260216.fa56d7d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/mkclb2h4khircsldp4ijyx3p8g6xpwqd-source`

### Notify maintainers

@AtilaSaraiva @ConradMearns @zaninime @qbit @kashw2 @w-lfchen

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
GitHub: https://github.com/NixOS/nixpkgs/issues/491542
