From: "ssoouurrggrraappeess" <ssoouurrggrraappeess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: prismlauncher: Cannot launch Minecratf (GLFW error 65542: EGL: Failed to get EGL display: Success.)
Date: Thu, 21 Aug 2025 02:11:26 +0000
Message-ID: <435453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435453
X-GitHub-Login: ssoouurrggrraappeess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When attempting to launch Minecraft from prismlauncher, it fails, opens a tiny file dialog which says the following:
"Minecraft

GLFW error 65542: EGL: Failed to get EGL display: Success.
Please make sure you have up-to-date drivers (see aka.ms/mcdriver for instructions)."

I have tried all the Java installations available, to no avail. My OS, Java, the AMD drivers, and prismlauncher are all on unstable.

### Steps to reproduce

Add prismlauncher to systemPackages
Log in to prismlauncher
Create Minecraft instance
Attempt to launch instance
Tiny file dialog appears

### Expected behaviour

When launching Minecraft from prismlauncher, Minecraft launches

### Screenshots

https://github.com/user-attachments/assets/bda661e5-c233-4ce5-a93e-8dae3c3d85b1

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
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/pxnx7dbr0pz3qpgw2r315wdbb00afdw7-source`

### Notify maintainers

@Minion3665
@Scrumplex
@getchoo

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
GitHub: https://github.com/NixOS/nixpkgs/issues/435453
