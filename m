From: "highghlow" <highghlow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: linuxPackages.kernel on i686-linux
Date: Thu, 03 Dec 2026 18:09:08 +0000
Message-ID: <597152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597152
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

- Check out nixpkgs `773a579514717a3f0df2048bdea02163d5c7e0f7` (current `master`)
- `nix-build -A pkgsi686Linux.linuxPackages.kernel`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
warning: unused option: ACPI_FPDT
warning: unused option: ACPI_HMAT
warning: unused option: CRC32_SELFTEST
warning: unused option: CRYPTO_TEST
warning: unused option: EXT3_FS_POSIX_ACL
warning: unused option: EXT3_FS_SECURITY
warning: unused option: HVC_XEN
warning: unused option: HVC_XEN_FRONTEND
warning: unused option: KEXEC_FILE
warning: unused option: KEXEC_HANDOVER
warning: unused option: NUMA
warning: unused option: NUMA_BALANCING
warning: unused option: PCI_XEN
warning: unused option: POWER_RESET_GPIO
warning: unused option: POWER_RESET_GPIO_RESTART
warning: unused option: RCU_LAZY
warning: unused option: SWIOTLB_XEN
error: unused option: TCP_AO
warning: unused option: XEN
warning: unused option: XEN_BACKEND
warning: unused option: XEN_BALLOON
warning: unused option: XEN_BALLOON_MEMORY_HOTPLUG
warning: unused option: XEN_DOM0
warning: unused option: XEN_EFI
warning: unused option: XEN_HAVE_PVMMU
warning: unused option: XEN_MCE_LOG
warning: unused option: XEN_PVH
warning: unused option: XEN_PVHVM
warning: unused option: XEN_SAVE_RESTORE
warning: unused option: XEN_SYS_HYPERVISOR
error: build of '/nix/store/ir4ky4x1ndpwlb5gxzrm5ik7yzqrq6nk-linux-config-6.18.66.drv' on 'ssh://nixer@server.net.int' failed: Cannot build '/nix/store/ir4ky4x1ndpwlb5gxzrm5ik7yzqrq6nk-linux-config-6.18.66.drv'.
```

### Additional context

The same issue occurs on 26.11, but not 26.05.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.65, NixOS, 27.05 (Axolotl), 27.05.20261201.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/d5zb85hrkdhnzdcxlr49rmy7v0vyrf26-source`

### Notify maintainers

@thoughtpolice @alyssais @K900 @Ma27 @zowoq @balsoft @andir @pyrox0 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/597152
