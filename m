From: "Dslyexiac" <Dslyexiac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linux-firmware: AV1 decoding artifacts on AMD GPUs after linux-firmware 20260810
Date: Mon, 17 Aug 2026 20:22:54 +0000
Message-ID: <553701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/553701
X-GitHub-Login: Dslyexiac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

After linux-firmware update to 20260810, hardware AV1 decoding (both VA-API and Vulkan) produces artifacts, mostly color banding splitting image in half. Other codecs are fine. This has been reported on other distros, including Arch-based ones, people found this to be caused by a new firmware update for AMD GPUs.

Specs:
CPU: Intel i7 12700
GPU: VGA compatible controller: Advanced Micro Devices, Inc. [AMD/ATI] Navi 48 [Radeon RX 9070/9070 XT/9070 GRE] (rev c0)

### Steps to reproduce

Playback AV1 encoded videos with hardware acceleration using an AMD GPU (unknown exactly which of them the firmware update effects).

### Expected behaviour

Not having video artifacts.

### Screenshots

https://github.com/user-attachments/assets/8ea52328-375b-490f-aba5-be9a356ecb6f

https://github.com/user-attachments/assets/6162aa50-986a-484b-a236-3014f6ebb8a9

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.8, NixOS, 26.05 (Yarara), 26.05.20260810.2c942a8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"home-manager-26.05.tar.gz, nixos-26.05"`
 - nixpkgs: `/nix/store/czsqs4q4g0d87lnz7pyda4frbynbqp0k-source`

### Notify maintainers

@fpletz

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
GitHub: https://github.com/NixOS/nixpkgs/issues/553701
