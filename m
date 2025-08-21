From: "ZhiZe-ZG" <ZhiZe-ZG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/xfce: Mouse and keyboard not working when using Lemurs
Date: Thu, 21 Aug 2025 08:42:53 +0000
Message-ID: <435517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435517
X-GitHub-Login: ZhiZe-ZG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When using the Lemurs display manager packaged in NixOS (nixpkgs), logging into an XFCE session results in no mouse or keyboard input. Other DMs, such as Ly, work fine with the same XFCE setup.

I'm not sure if it's a problem of lemurs itself or the nix files that install lemurs.

### Steps to reproduce

Write this in configuration:

```nix
services.xserver.desktopManager.xfce.enable = true;
services.xserver.displayManager.lemurs.enable = true;
```

Then rebuild, switch and reboot.

After login, mouse and keyboard don't have respond.

Other window manager (like leftwm) also not work with lemurs.

### Expected behaviour

XFCE session should accept input devices, similar to other DMs like Ly.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.42, NixOS, 25.11 (Xantusia), 25.11.20250819.97eb7ee`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/0nhqsm3lzxj71a9asqy05l1v9y7pqfc1-source`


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
GitHub: https://github.com/NixOS/nixpkgs/issues/435517
