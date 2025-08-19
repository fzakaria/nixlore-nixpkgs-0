From: "jcstryker" <jcstryker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openmw-tes3mp: openmw-launcher cannot find binary & crash on loading area
Date: Tue, 19 Aug 2025 02:06:00 +0000
Message-ID: <434886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434886
X-GitHub-Login: jcstryker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I am noticing two errors when trying to run openmw-tes3mp

The first is this `Could not find tes3mp-browser` error when running the `openmw-launcher` desktop file or via the command line.

If I manually run `tes3mp-browser` I can browse for servers but if I try to enter a game (confirmed that the plugins match and I am using the steam version) it crashes when loading the initial area.

### Steps to reproduce

1. Install `openmw-tes3mp` via `home-manager` in a flake.
2. Execute the `tes3mp-browser` or `openmw-launcher` to see the above errors.
3. No modifications to default openmw settings are needed to reproduce. The above errors were seen in the GNOME DE.

### Expected behaviour

The `openmw-launcher` binary should be able to launch `tes3mp-browser`

### Screenshots

https://github.com/user-attachments/assets/ab024995-63ce-4224-b988-b9d01a1d7232

https://github.com/user-attachments/assets/8f2dad86-6d78-4392-821d-ac0f896c022b

https://github.com/user-attachments/assets/9177b8d7-968c-4f44-bc21-63a528060d40

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.9, NixOS, 25.11 (Xantusia), 25.11.20250814.fbcf476`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/75d0qr8zvhv921ili0y2fqxa5drk9xpi-source`
```
### Notify maintainers

@peterhoeg
@marcin-serwin
@trofi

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
GitHub: https://github.com/NixOS/nixpkgs/issues/434886
