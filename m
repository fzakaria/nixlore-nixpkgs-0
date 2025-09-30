From: "deephack1982" <deephack1982@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: intune-portal: Unable to initialize GTK+
Date: Tue, 30 Sep 2025 12:56:25 +0000
Message-ID: <447473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447473
X-GitHub-Login: deephack1982
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

If I install intune-portal in my config or start a nix shell with it referenced trying to start the application produces the following error message.

thread 'main' panicked at intune-portal/src/main.rs:21:17:
Unable to initialize GTK+, make sure GTK3 is installed: BoolError { message: "Failed to initialize GTK", filename: "/home/vscode/.cargo/registry/src/pkgs.dev.azure.com-e85e406ce28526e8/gtk-0.18.1/src/rt.rs", function: "gtk::rt::init", line: 141 }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
Aborted (core dumped)

### Steps to reproduce

1. nix shell nixpkgs#intune-portal
2. intune-portal

### Expected behaviour

The application should start

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.8, NixOS, 25.05 (Warbler), 25.05.20250923.d1d8831`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos-25.05, nixos-hardware"`
 - nixpkgs: `/nix/store/8f82n9hqi52fk1i2fvznh4qd85a4g595-source`

### Notify maintainers


@rhysmdnz 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/447473
