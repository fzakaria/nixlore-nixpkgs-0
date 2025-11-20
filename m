From: "DemiMarie" <DemiMarie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/modules/system/boot/loader/grub/grub.nix: fails to honor boot.kernelParams
Date: Thu, 20 Nov 2025 20:33:01 +0000
Message-ID: <463550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463550
X-GitHub-Login: DemiMarie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When using the GRUB bootloader, `boot.kernelParams` is ignored.  This makes it very difficult to use a serial console.

### Steps to reproduce

Set `boot.kernelParams = [ "console=ttyS0" ]` and `boot.loader.grub.enable = true`.

### Expected behaviour

`console=ttyS0` added to kernel command line.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

This makes it very hard to use serial consoles provided by recovery environments, such as serial-over-LAN.

### System metadata

system: "x86_64-linux", multi-user?: yes, version: nix-env (Nix) 2.31.2, channels(root): "nixos, nixpkgs", nixpkgs: /nix/store/nwkl6qniwivgslnp5mg4mj1m0aagpm25-nixos/nixos


### Notify maintainers

Not sure if there are any.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/463550
