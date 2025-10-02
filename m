From: "eliahreeves" <eliahreeves@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nixos: Regression: Latest graphical isos don't work on my laptop. Old installations can't update
Date: Thu, 02 Oct 2025 22:44:58 +0000
Message-ID: <448088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448088
X-GitHub-Login: eliahreeves
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

If I download the latest graphical iso and boot into it it usually crashes or freezes after the screen that lets you choose the kernel and the wm. Sometimes it doesn't crash, but then the is no network card detected. ip link only shows the loopback device. This is an issue on both latest kernel and LTS. Using an older iso (I belive anything before September) works flawlessly.

I installed NixOS on my system with an iso from late June and I am currently pinned to nixpkgs 20075955deac2583bb12f07151c2df830ef346b4. If I update my computer usually freezes or crashes on boot. Sometimes it starts, but then there is no network device detected.

I have similar issues using the latest archlinux iso, but beta fedora with 6.17 seems fine.

### Steps to reproduce

Try to install NixOS on certain laptops. I have a System76 Pangolin 15. Someone on reddit described the same problem on a Asus vivobook s 16 with the Ryzen ai 7

### Expected behaviour

Installer works

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.1, NixOS, 25.11 (Xantusia), 25.11.20250819.2007595`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/pxnx7dbr0pz3qpgw2r315wdbb00afdw7-source`


### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/448088
