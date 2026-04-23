From: "alex007sirois" <alex007sirois@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: eas-cli: most commands are not found
Date: Thu, 23 Apr 2026 14:54:32 +0000
Message-ID: <512803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512803
X-GitHub-Login: alex007sirois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

`eas-cli` is missing most commands/functionalities.

### Steps to reproduce

When you run `eas` you will only see `autocomplete` and `help` under COMMANDS section. TARGETS section which lists (account, branch, build, etc.) is entirely missing.

### Expected behaviour

All commands of eas-cli should be available:
- build
- deploy
- env
- submit
- ...

### Screenshots

On `nixos-25.11`:

https://github.com/user-attachments/assets/ac59d432-f79e-4ccb-a8bc-c6f17d768392

On `nixpkgs-unstable`:

https://github.com/user-attachments/assets/cbfee050-3a43-4663-8d22-90c4a3509e69

### Relevant log output
```console

```
### Additional context

A previous issue for the same problem was logged last year: https://github.com/NixOS/nixpkgs/issues/382259

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.22, NixOS, 26.05 (Yarara), 26.05.20260414.4bd9165`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - nixpkgs: `/nix/store/0d1kf07ph2ply64i1y247f9q2an9cw00-source`

### Notify maintainers

@zestsystem
@azban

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
GitHub: https://github.com/NixOS/nixpkgs/issues/512803
