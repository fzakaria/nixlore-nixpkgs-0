From: "ieNcos" <ieNcos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clash-verge-rev: service mode, installer not found
Date: Sun, 05 Oct 2025 06:47:58 +0000
Message-ID: <448749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448749
X-GitHub-Login: ieNcos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

after I rebuild the system, the clash-verge-rev has been reinstalled. and I need to install the service mode again. But it reports an error: installer not found. So I can't install service mode, thus also can't use TUN mode.

### Steps to reproduce

1. use unstable version in flake and run `nix flake update` to switch to the current unstable nixpkgs
2. rebuild the system
3. open clash-verge
4. install service mode(服务模式)

### Expected behaviour

install successfully

### Screenshots

https://github.com/user-attachments/assets/09a1d33d-782a-4fbc-9359-176fcc5f4ef1

### Relevant log output
can't find the position of log file. I click “日志位置” and get nothing. Maybe it's because that I use hyprland and it doesn't have a file manager? I install dolphin but clash-verge doesn't open dolphin either.
What should I do to get the log?

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.49, NixOS, 25.11 (Xantusia), 25.11.20251002.7df7ff7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/9v6qa656sq3xc58vkxslqy646p0ajj61-source`

### Notify maintainers

@Guanran928 @Bot-wxt1221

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
GitHub: https://github.com/NixOS/nixpkgs/issues/448749
