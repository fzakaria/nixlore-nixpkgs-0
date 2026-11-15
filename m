From: "SJ-Fang23" <SJ-Fang23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zellij: the new `zellij terminal` feature is broken
Date: Sun, 15 Nov 2026 10:05:45 +0000
Message-ID: <588533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/588533
X-GitHub-Login: SJ-Fang23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The latest zellij 0.46.0 version introduced ```zellij terminal``` command, but it failed with 

```
failed to create a windowing event loop

Caused by:
    os error at /build/zellij-unwrapped-0.46.0-vendor/source-registry-0/winit-0.30.13/src/platform_impl/linux/wayland/event_loop/mod.rs:89: The wayland library could not be loaded
```

Perhaps need to add wayland as dependency?

### Steps to reproduce

1. Install Zellij
2. type
```bash
zellij terminal
```
in terminal

### Minimal reproducer

```nix

```

### Expected behaviour

zellij terminal should work?

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.0-79-generic, Kylin, 银河麒麟桌面操作系统V11, nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/6zz2qxlfb2y304f5ka689y3j3fghz433-source`

### Notify maintainers

@therealansh 
@0x4A6F 
@wahjava 
@matthiasbeyer 
@ryan4yin 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/588533
