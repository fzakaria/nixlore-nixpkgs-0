From: "gamebeaker" <gamebeaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ungoogled-chromium: missing chinese chars
Date: Tue, 10 Feb 2026 13:33:41 +0000
Message-ID: <489088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489088
X-GitHub-Login: gamebeaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

potential duplicate of: #459131 as the issue is for Brave and not ungoogled-chromium i open this issue.
the fix mentioned in a [comment](https://github.com/NixOS/nixpkgs/issues/459131#issuecomment-3829849909) works also for ungoogled-chromium.
Chinese character seem to be missing.

### Steps to reproduce

1. visit: https://www.69shuba.com/txt/90442/41012229 in ungoogled-chromium
2. see a page with nearly no content.
3. visit the same page in firefox.

### Expected behaviour

I can see the content.

### Screenshots

ungoogled-chromium:

https://github.com/user-attachments/assets/a4630e3d-41e4-4753-96e5-95017c5ad334

firefox:

https://github.com/user-attachments/assets/f1d77467-1670-4179-81c2-1b958ec5d31a

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.67, NixOS, 25.11 (Xantusia), 25.11.5672.2db38e08fdad`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/qhnx0ph0knnlm539k1kss10l7q1n9vbz-nixos-25.11/nixos`

### Notify maintainers

@networkException
@emilylange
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
GitHub: https://github.com/NixOS/nixpkgs/issues/489088
