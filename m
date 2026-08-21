From: "toimine" <toimine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?samplv1:_doesn=E2=80=99t_get_detected_by_DAWs?=
Date: Fri, 21 Aug 2026 09:45:41 +0000
Message-ID: <554999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554999
X-GitHub-Login: toimine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

The standalone executable launches just fine, while DAWs like Ardour and Qtractor (those are the ones I’ve checked) fail to detect it.

### Steps to reproduce

1. Set up environment variables; I’ve attached the relevant part which lets other plugins get detected

[env.txt](https://github.com/user-attachments/files/31300212/env.txt)

2. Add samplv1 to your environment.systemPackages, also add your favourite DAW
3. sudo nixos-rebuild switch, then reboot to regenerate the environment variables (I actually don’t know if you have to, but I did it just in case)
4. Check installed plugins (in Ardour they’re at Window→Plugin Manager)

### Expected behaviour

Samplv1 would be listed as an available plugin

### Screenshots

https://github.com/user-attachments/assets/f5470f72-a3b8-4eb5-ad3c-13d2512c4efa

### Relevant log output
```console
there are no logs
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.43, NixOS, 26.05 (Yarara), 26.05.7376.fcb8fcd6bf2d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos-26.05, unstable"`
 - nixpkgs: `/nix/store/a4nh8zzwmc645miafncpl7hnfz4ncnd9-nixos-26.05/nixos`

### Notify maintainers

This package has no maintainers. If you find it useful, please consider becoming a maintainer!

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/554999
