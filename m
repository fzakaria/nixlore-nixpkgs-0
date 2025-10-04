From: "andrew-isakov" <andrew-isakov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PACKAGENAME: QEMU-OVMF
Date: Sat, 04 Oct 2025 06:13:09 +0000
Message-ID: <448455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448455
X-GitHub-Login: andrew-isakov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

After this commit bont't boot UEFI VMs QEMU-KVM
```
Version 1036 -> 1037:
  nixos-system-andrew: 25.11.20251003.228ba70 → 25.11.20251003.a1593cd
  qemu: ε → ∅
  qemu-ovmf: ∅ → ε
```


### Steps to reproduce

rebuild on master nixpkgs

### Expected behaviour

qemu-kvm boot UEFI Vms

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.10, NixOS, 25.11 (Xantusia), 25.11.20251003.a1593cd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/66vc7n0kq4fihfd26y2m2lala9m0rnil-source`


### Notify maintainers

@malt3

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

:+1

---
GitHub: https://github.com/NixOS/nixpkgs/issues/448455
