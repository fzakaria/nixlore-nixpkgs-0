From: "aspauldingcode" <aspauldingcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] plugin-playground: init at 1.0-pre
Date: Tue, 23 Jun 2026 03:35:14 +0000
Message-ID: <534452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534452
X-GitHub-Login: aspauldingcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream Plugin Playground macOS tool.

https://github.com/CoreBedtime/playground

This application is the successor to Ammonia Injector.
It allows macOS developers to create macOS tweaks, such as Window Managers, macOS theming tools, change runtime behavior.

Plugin Playground can support tweaks such as Apple Sharpener, Glow Themer, Lisa Themer, TintedMac, macOS Brutalism, Oowm, and more.

It is important for supporting macOS customization.
nix-darwin will be getting a PR soon for customizing Plugin Playground.

> # Plugin Playground
> An open-source general-purpose runtime tweak system for macOS Apple Silicon.
>
> Warning
> System Integrity Protection (SIP) must be partially disabled — csrutil enable --without debug — this allows us to access to initproc, as well as set hardware breakpoints on other processes. SIP only needs to allow debugging, not fully off.
>
> Plugin Playground provides a framework for intercepting and modifying the behavior of running processes. It's the foundation for building runtime plugins, introspection tools, and behavior-modification tweaks on modern macOS.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/534452
base-commit: 632ab50a1ab16ae71f4fd131759f23566dcf6dec
