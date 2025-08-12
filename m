From: "Vonsild" <Vonsild@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: maestral-gui: v1.9.4 thinks it is v1.9.3 and wants to update
Date: Tue, 12 Aug 2025 09:24:11 +0000
Message-ID: <433048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433048
X-GitHub-Login: Vonsild
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Thank you, for making Dropbox work :D

I am running Nixos 25.05 with Cinnamon. The issue was also there on 24.11.

Whenever I start my system, maestral wants to update from v1.9.3 to v1.9.4. I am already running v1.9.4 as far as I'm able to tell.
```
nix-store -q --references /var/run/current-system/sw | cut -d'-' -f2- | grep maestral
maestral-qt-1.9.4
```
Screenshot from "Maestral Settings":
https://github.com/user-attachments/assets/135c02f4-5b28-4f0d-9c9e-358b838e63ac
Note that it says v1.9.3

configuration.nix:
```
  environment.systemPackages = with pkgs; [
    ...
    maestral-gui
    ...
  ]
 ```
### Steps to reproduce

Install maestral-gui
Restart system

### Expected behaviour

maestral should "know" it's 1.9.4

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.41, NixOS, 25.05 (Warbler), 25.05.808020.c5f08b62ed75`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/i3lripzw77x80yrbmdcf22sdfn13jfn1-nixos-25.05/nixos`

### Notify maintainers

@peterhoeg @SFrijters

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
GitHub: https://github.com/NixOS/nixpkgs/issues/433048
