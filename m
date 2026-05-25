From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/modules/i18n/input-method/ibus.nix: should allow configuring ibus but disable autostart
Date: Mon, 25 May 2026 03:24:44 +0000
Message-ID: <523862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523862
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

As per https://github.com/ibus/ibus/issues/2908#issuecomment-4530074691

> When logging into niri with niri-session I get this error:
>
> IBus Notification
> iBus should be called from the desktop session in Wayland. For KDE, you can launch ‘systemsettings; utlility and go to “Input & Output” → “Keyboard” → “Virtual keyboard” section and select “iBus Wayland” icon and click “Apply” button to configure iBus in Wa….

In this message I was told that problem is that ibus should not autostart with wayland.

https://github.com/ibus/ibus/issues/2908#issuecomment-4530074691

### Steps to reproduce

1. Set `i18n.inputMethod.enable` to true
2. Set `i18n.inputMethod.type` to `ibus`.
3. Run niri-session from console window.

### Expected behaviour

Should not get the error notification after logging in.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.137, NixOS, 25.11 (Xantusia), 25.11.20260518.687f05a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.5`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/0mrdxm84242xz3anvbrvdllp3p24b1jy-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/523862
