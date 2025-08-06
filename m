From: "JianleiZhang" <JianleiZhang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: joplin-desktop: The incorrect time zone was used
Date: Wed, 06 Aug 2025 12:29:42 +0000
Message-ID: <431447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431447
X-GitHub-Login: JianleiZhang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When using joplin-desktop, it was found that the document timestamp does not match the current system time.

### Steps to reproduce

In joplin-deskop, open the Developer Tools and execute the `Date()` function. You will find the returned timezone does not match the system's current timezone.

### Expected behaviour

The time zone ofjoplin-desktop should match the current system time zone.

### Screenshots

Time zone in joplin-desktop.
https://github.com/user-attachments/assets/faf38aed-72ca-4fed-a1ba-68b6252e7385

Time zone in current system.
https://github.com/user-attachments/assets/f70ae1ba-aa0b-4161-8bbe-83021fd83c5b

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.33, NixOS, 25.11 (Xantusia), 25.11.20250614.41da1e3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/a4wf74piifb6cpmkyisrzjcac62dvf9q-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/431447
