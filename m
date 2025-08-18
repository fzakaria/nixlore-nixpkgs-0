From: "fazo96" <fazo96@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lmstudio: rocm not working
Date: Mon, 18 Aug 2025 18:37:18 +0000
Message-ID: <434789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434789
X-GitHub-Login: fazo96
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

LM Studio cannot detect or use my GPU (AMD 6900 xt) via rocm.

### Steps to reproduce

Run `lmstudio` with a AMD rocm compatible GPU then try enabling rocm in the hardware settings within the app

### Expected behaviour

my GPU is seen and usable via rocm

### Screenshots

https://github.com/user-attachments/assets/da41e086-a4c5-48bf-9835-f87820b6cd12
https://github.com/user-attachments/assets/088984f6-9fa8-4d9b-8de7-bb3111759ddf

### Relevant log output
```console

```
### Additional context

 Vulkan works.

I have rocm working via `llama-cpp` compiled with rocm support and also via ollama service with `acceleration = "rocm"`

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.16.0, NixOS, 25.11 (Xantusia), 25.11pre844474.fbcf476f790d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos"`
 - channels(fazo): `""`
 - nixpkgs: `/nix/store/vplppc314kw26jgf4abhxns52j4j2dxf-nixos/nixos`

### Notify maintainers

@crertel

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
GitHub: https://github.com/NixOS/nixpkgs/issues/434789
