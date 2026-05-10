From: "papalouf" <papalouf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Anytype : not deploy correctly on NixOS 25.11 (no menu entry, duplicate dock with whatsapp-electron)
Date: Sun, 10 May 2026 16:47:25 +0000
Message-ID: <518769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518769
X-GitHub-Login: papalouf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Hello ,

When package `anytype` is installed (latest available in channel 25.11 , v0.54.11), there is no menu entry created and no dock icon too.

When installed in parallel with package `whatsapp-electron`, it uses the dock icon of whatsapp-electron.

Can only be launched by executing the "anytype" command from terminal or from

### Steps to reproduce

- install package `anytype` via your NixOS configuration (e.g. /etc/nixos/configuration.nix file)
- check in your app menu => no entry
- reboot your system and recheck in your app menu => no entry
- launch anytype by executing `anytype` command (in your terminal or your app menu) => no dock icon
- install package `whatsapp-electron` via your NixOS configuration
- launch anytype by executing `anytype` command (in your terminal or your app menu) => use `whatsapp-electron` dock icon

### Expected behaviour

- having an App Menu entry for anytype
- having a dock icon for anytype
- do not use another electron based app dock icon

### Screenshots

https://github.com/user-attachments/assets/844ba097-a5e2-4a36-a408-81aa11e7faaf

https://github.com/user-attachments/assets/6ba4fe23-763e-486d-af2d-289d3b5c0515

https://github.com/user-attachments/assets/e3190aa7-308f-42cf-afd8-32530e12defa

https://github.com/user-attachments/assets/bdedab33-8a50-4df0-9866-5d942fccab91

### Relevant log output
```console

```
### Additional context

It worked as expected 2 weeks ago and more, and suddently having this strange behaviour.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.3, NixOS, 25.11 (Xantusia), 25.11.10470.0c88e1f2bdb9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.5`
 - channels(root): `"nixos-25.11, nixos-hardware"`
 - nixpkgs: `/nix/store/h8i996g5ql53vn9gimxp4gmiviiymf5p-nixos-25.11/nixos`

### Notify maintainers

@autrimpo  @Adda0  @kira-bruneau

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
GitHub: https://github.com/NixOS/nixpkgs/issues/518769
