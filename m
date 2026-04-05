From: "Kladki" <Kladki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: signal-desktop: memory leak
Date: Sun, 05 Apr 2026 20:46:32 +0000
Message-ID: <507068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507068
X-GitHub-Login: Kladki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Signal desktop appears to leak memory. The memory usage keeps increasing over time, and I just got this notification about it:

https://github.com/user-attachments/assets/4d51e2e6-7651-4e9a-9bda-4a81e3d3cdc0

### Steps to reproduce

1. Open signal desktop
2. Use it to message people over time
3. Watch memory usage to rise rapidly over time

### Expected behaviour

For the memory usage to stay somewhat consistent.

### Screenshots

Screenshot from before:

https://github.com/user-attachments/assets/4eb360ec-e8aa-4a49-bdce-24ae84dd5313

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.10, NixOS, 26.05 (Yarara), 26.05.20260401.6201e20`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/xaknai40sz4yyy5658prwrwmfycj4xvm-source`

### Notify maintainers

@eclairevoyant @Iamanaws @marcin-serwin @teutat3s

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
GitHub: https://github.com/NixOS/nixpkgs/issues/507068
