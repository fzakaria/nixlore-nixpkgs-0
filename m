From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steam: pactl: command not found
Date: Sat, 30 May 2026 01:01:35 +0000
Message-ID: <525793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525793
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

I see this error when running steam from terminal:

`sh: line 1: pactl: command not found`

I guess adding pulseaudio package as dependency solves it.

### Steps to reproduce

1. run steam, check terminal output

### Expected behaviour

no errors

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Steam Beta Branch:  Steam Beta Update
Steam Version:  1780020862
Steam Client Build Date:  Fri, May 29, 2026 02:04 UTC -08:00
Steam Web Build Date:  Fri, May 29, 2026 03:54 UTC -08:00
Steam API Version:  SteamClient023

I don't know if this is also something that we can improve:

```
pressure-vessel-wrap[458298]: W: "/run/current-system/sw/bin/getent" is unlikely to appear in "/run/host"
pressure-vessel-wrap[458298]: W: Unable to determine architecture of provider / ldconfig: Error reading "(null)" ELF header: invalid `Elf' handle
pressure-vessel-wrap[458298]: W: "run/opengl-driver/share/drirc.d" is unlikely to appear in "/run/host"
pressure-vessel-wrap[458298]: W: "run/opengl-driver-32/share/drirc.d" is unlikely to appear in "/run/host"
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.87, NixOS, 25.11 (Xantusia), 25.11.10684.8fd9daa3db09`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.5`
 - channels(root): `"agenix, home-manager-25.11.tar.gz, nixos-25.11, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/store/fxi8lviscg8j27y7km48y7n6x34m8xqi-nixos-25.11/nixos`


### Notify maintainers

@jagajaga @Atemu @K900 @mkg20001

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
GitHub: https://github.com/NixOS/nixpkgs/issues/525793
