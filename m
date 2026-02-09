From: "matous-volf" <matous-volf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnomeExtensions.system-monitor: doesn't appear in the panel
Date: Mon, 09 Feb 2026 09:14:30 +0000
Message-ID: <488663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488663
X-GitHub-Login: matous-volf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

The system monitor is not appearing in the top panel.

### Steps to reproduce

Install the package:

```
  environment.systemPackages = [
    pkgs.gnomeExtensions.system-monitor
  ];
```

I tried this one too:

```
  environment.systemPackages = [
    pkgs.gnome-shell-extensions
  ];
```

Then enable the System monitor extension in Gnome and observe nothing appearing in the top panel.

I tried to reboot, didn't help. Other extensions work fine, tried disabling them and didn't help.

### Expected behaviour

The system monitor should appear in the top panel.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I tried

```
journalctl -f
```

and no logs were emitted regarding the extension.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.69, NixOS, 25.11 (Xantusia), 25.11.5581.23d72dabcb3b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/xhndz0k8br0x5w4khdacby96r1j8l9pi-nixos-25.11/nixos`

### Notify maintainers

@honnip 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/488663
