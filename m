From: "argosnothing" <argosnothing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wf-recorder: Option 'pix_fmts' is not a runtime option and so cannot be set after the object has been initialized
Date: Sat, 15 Nov 2025 18:17:25 +0000
Message-ID: <461996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461996
X-GitHub-Login: argosnothing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

On running wf-recorder

https://github.com/user-attachments/assets/c05d9a72-20ab-496f-9d87-5d5a55d25940

This was after a nixpkgs update yesterday.

### Steps to reproduce

Install wf-recorder off of current nixpkgs-unstable, attempt to record video using wf-recorder.

### Expected behaviour

wf-recorder properly records video

### Screenshots

https://github.com/user-attachments/assets/a8a19c20-3a56-4364-9176-0436553878b0

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

`
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.57, NixOS, 25.11 (Xantusia), 25.11.20251112.c5ae371`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.3`
 - nixpkgs: `/nix/store/c9asdiqw1rf5qwdjz26f57hp68ppb8fc-source`

`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/461996
