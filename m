From: "Aracnoss" <Aracnoss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/Flirc: Flirc GUI issues
Date: Thu, 01 Jan 2026 18:11:06 +0000
Message-ID: <475977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475977
X-GitHub-Login: Aracnoss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Flirc GUI seems to have one of two possible issues:
1. It is not being installed as an application (I imagine this is *more* intentional for a gui app)
2. It is not being installed in the bin as a shell command.

This is resulting in it not being accessible without launching it by going into the nix store itself.

### Steps to reproduce

1. Set `hardware.flirc.enable` to true.
2. Prove installation by launching `flirc_util`
3. Attempt to launch gui `flirc` application via either shell or app launcher.
4. It will not exist in either.

### Expected behaviour

Either flirc gui app should be in app launcher or launchable via shell command (I assume the former is more ideal for a gui app).

### Screenshots

flirc_util
https://github.com/user-attachments/assets/eee910f3-2f4b-4573-905c-5c49c5dce88e
flirc (gui)
https://github.com/user-attachments/assets/8a904229-90c5-4470-942d-55470ea4d77a

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.11-xanmod1, NixOS, 26.05 (Yarara), 26.05.20251211.2fbfb1d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - nixpkgs: `/nix/store/3x4zykgw2993df9a4l3dqcl7la79f4hf-source`
```
### Notify maintainers

@aanderse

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
GitHub: https://github.com/NixOS/nixpkgs/issues/475977
