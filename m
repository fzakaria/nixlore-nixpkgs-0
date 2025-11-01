From: "sapkovskijzmyh-art" <sapkovskijzmyh-art@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nekoray: QNetworkReply::NetworkError code: 4294965377
Date: Sat, 01 Nov 2025 19:35:55 +0000
Message-ID: <457613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457613
X-GitHub-Login: sapkovskijzmyh-art
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

I have an error in nekoray that I described above: [Error] Core: QNetworkReply::NetworkError code: 4294965377
How can I solve it?

### Steps to reproduce

Set up a Tun connection by typing into my configuration.nix
programs.nekoray = {
    enable = true;
    tunMode.enable = true;
  };

this fixed Tun but didn't fix the problem with error.
I also tried to run Nekoray through sudo, which didn't affect the situation either

### Expected behaviour

I was hoping that the Tun mod fix would solve the problem, but it didn't work out

### Screenshots

https://github.com/user-attachments/assets/37bea247-0bd0-46ba-a18b-62bf5c31c4b0

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.54, NixOS, 25.05 (Warbler), 25.05.811621.c8aa8cc00a5c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/c0im2n1ry3iydnrmq6qdspn3r773nk98-nixos-25.05.811621.c8aa8cc00a5c/nixos`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/457613
