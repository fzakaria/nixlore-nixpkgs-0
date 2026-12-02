From: "notaclementine" <notaclementine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: limine: add support for config.hardware.deviceTree
Date: Wed, 02 Dec 2026 21:06:56 +0000
Message-ID: <596803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596803
X-GitHub-Login: notaclementine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

My phone requires custom device trees but due to not wanting to reflash the phone every update uboot is not built with them. systemd-boot nixos module already supports loading the device trees with `boot.loader.systemd-boot.installDeviceTree` and limine supports loading the device trees with a `dtb_path` per boot menu entry, but the nixos module/installer (the old python one or the new rust one) does not implement support for this. So I am requesting for that to be added pretty please, I cannot do it myself unfortunately.

### Steps to reproduce

read limine nixos options - not there
read limine installer python code - not there
read limine installer rust code - not there
read limine docs - is there
read systemd nixos module - is there

### Minimal reproducer

```nix

```

### Expected behaviour

limine to load the dtb for a generation into its matching bootmenu entry.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.18.65, NixOS, 27.05 (Axolotl), 27.05.20261129.e713fda`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/8k6krmi5gzqzbw28qr293mc8r0a85kzw-source`

### Notify maintainers

@johnrtitor @lzcunt @Moraxyc @Prince213 @programmerlexi @ryand56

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
GitHub: https://github.com/NixOS/nixpkgs/issues/596803
