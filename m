From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: linuxKernel.packages.linux_5_4.kernel.configfile
Date: Sat, 27 Sep 2025 03:39:39 +0000
Message-ID: <446528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446528
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Build `linuxKernel.packages.linux_5_4.kernel.configfile`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/job/nixpkgs/trunk/linuxKernel.packages.linux_5_4.kernel.aarch64-linux

### Relevant log output

```console
linux-config> warning: unused option: 9P_FSCACHE
linux-config> error: option not set correctly: CROS_EC (wanted 'm', got 'y')
linux-config> error: unused option: DEVICE_PRIVATE
linux-config> error: unused option: DRM_AMD_DC_DCN1_0
linux-config> error: unused option: DRM_AMD_DC_DCN2_0
linux-config> error: unused option: DRM_AMD_DC_DCN2_1
linux-config> error: unused option: DRM_NOUVEAU_SVM
linux-config> warning: unused option: DRM_VBOXVIDEO
linux-config> error: unused option: KERNEL_XZ
linux-config> warning: unused option: KEXEC_JUMP
linux-config> error: unused option: MEMORY_HOTREMOVE
linux-config> error: unused option: NET_ACT_BPF
linux-config> warning: unused option: PARAVIRT_SPINLOCKS
linux-config> error: unused option: PCI_P2PDMA
linux-config> warning: unused option: PCI_XEN
linux-config> error: unused option: RANDOM_TRUST_CPU
linux-config> warning: unused option: VBOXGUEST
linux-config> warning: unused option: XEN_HAVE_PVMMU
linux-config> warning: unused option: XEN_MCE_LOG
linux-config> warning: unused option: XEN_PVH
linux-config> warning: unused option: XEN_PVHVM
linux-config> warning: unused option: XEN_SAVE_RESTORE
linux-config> error: unused option: ZONE_DEVICE
```

### Additional context

Found while running nixpkgs-review on #446524

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.47, NixOS, 25.11 (Xantusia), 25.11.20250918.19b055b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.11.2) 2.31.1`
 - nixpkgs: `/nix/store/lqh77v3g5x9ais0wxagnibrw3sjw2019-source`

### Notify maintainers

@thoughtpolice @TredwellGit @K900 @Ma27 @NeQuissimus @alyssais

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/446528
