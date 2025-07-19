From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: webull-desktop: Various UI glitches
Date: Sat, 19 Jul 2025 14:20:07 +0000
Message-ID: <426675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426675
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

On the WeBull desktop app, the X axis on the charts is not labeled with the time (font loading issue?). Some of the panes also occasionally gets cut off (screenshots below) when I resize or move it. Resizing or moving the window itself can also sometimes cause the app to freeze and crash.

I tried installing the official .deb package on a Ubuntu VM, but I could not reproduce any of the above issues. I've also verified that the .deb is identical with the one used in the Nix derivation.

I've also tried completely rewriting the package using `buildFHSEnv`, but all the bugs persists.

I suspect that there's a missing/incompatible dependency, but the app isn't loudly complaining about it.

### Steps to reproduce

1. Open the app
2. Go to the "Stocks" page and observe the X axis
3. Go to the "Paper Trading" page and resize/move the panes

### Expected behaviour

No UI glitches

### Screenshots

On NixOS:

https://github.com/user-attachments/assets/118985e7-7f20-4f80-b498-987465c56b2b

On my Ubuntu VM:

https://github.com/user-attachments/assets/563e50b0-08da-4f4a-b1d1-e565d82ccd56

UI getting cut off (NixOS):

https://github.com/user-attachments/assets/d74f5320-4ea6-4155-afb5-ac9e1fa95a70

Options trading page (NixOS):

https://github.com/user-attachments/assets/246d2c98-ea31-4d2e-bd88-8e58cf6b30ac

On my Ubuntu VM:

https://github.com/user-attachments/assets/10ff08a6-50d2-4d4a-980d-46fcbb1d9a22

Minor cosmetic glitch (NixOS):

https://github.com/user-attachments/assets/c00052c0-4db1-43b4-bc54-2a66de76c284

On my Ubuntu VM:

https://github.com/user-attachments/assets/d992d0f8-0e2b-4205-81bd-a33bcc31163f

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.37, NixOS, 25.11 (Xantusia), 25.11.20250714.62e0f05`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source`

### Notify maintainers

@fauxmight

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
GitHub: https://github.com/NixOS/nixpkgs/issues/426675
