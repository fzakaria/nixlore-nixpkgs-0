From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ImageMagick: security issues < 7.1.2-25
Date: Thu, 11 Jun 2026 08:22:30 +0000
Message-ID: <530642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530642
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1900)

## [CVE-2026-53465](https://nvd.nist.gov/vuln/detail/CVE-2026-53465)

**6.2 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**ImageMagick: Heap Buffer Over-Write in SF3 encoder when writing multi-frame image**
ImageMagick is free and open-source software used for editing and manipulating digital images. Prior to version 7.1.2-25, a crafted multi-frame can result in a heap buffer over-write when encoding it with the SF3 encoder. This issue has been patched in version 7.1.2-25.

### References

- [https://github.com/ImageMagick/ImageMagick/security/advisories/GHSA-44cp-c3ww-9rv5](https://github.com/ImageMagick/ImageMagick/security/advisories/GHSA-44cp-c3ww-9rv5) (`x_refsource_CONFIRM`)

### Affected packages

- `imagemagick` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+imagemagick+in%3Atitle+-%3E+in%3Atitle))
  - 7.1.2-23@nixos-26.05
  - 7.1.2-23@nixos-unstable
- `imagemagickBig` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+imagemagickBig+in%3Atitle+-%3E+in%3Atitle))
  - 7.1.2-23@nixos-26.05
  - 7.1.2-23@nixos-unstable
- `imagemagick_light` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+imagemagick_light+in%3Atitle+-%3E+in%3Atitle))
  - 7.1.2-23@nixos-26.05
  - 7.1.2-23@nixos-unstable
Affected package maintainers: cc @dotlambda, @faukah, @rhendric

## [CVE-2026-53462](https://nvd.nist.gov/vuln/detail/CVE-2026-53462)

**5.9 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**ImageMagick: Use-After-Free when allocation in CheckPrimitiveExtent fails**
ImageMagick is free and open-source software used for editing and manipulating digital images. Prior to versions 6.9.13-50 and 7.1.2-25, when an allocation fails in CheckPrimitiveExtent this can result in a heap-use-after-free and result in a crash. This issue has been patched in versions 6.9.13-50 and 7.1.2-25.

### References

- [https://github.com/ImageMagick/ImageMagick/security/advisories/GHSA-px7q-ggqj-hcf2](https://github.com/ImageMagick/ImageMagick/security/advisories/GHSA-px7q-ggqj-hcf2) (`x_refsource_CONFIRM`)

### Affected packages

- `imagemagick` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+imagemagick+in%3Atitle+-%3E+in%3Atitle))
  - 7.1.2-23@nixos-26.05
  - 7.1.2-23@nixos-unstable
- `imagemagickBig` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+imagemagickBig+in%3Atitle+-%3E+in%3Atitle))
  - 7.1.2-23@nixos-26.05
  - 7.1.2-23@nixos-unstable
- `imagemagick_light` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+imagemagick_light+in%3Atitle+-%3E+in%3Atitle))
  - 7.1.2-23@nixos-26.05
  - 7.1.2-23@nixos-unstable
Affected package maintainers: cc @dotlambda, @faukah, @rhendric

## [CVE-2026-53460](https://nvd.nist.gov/vuln/detail/CVE-2026-53460)

**7.5 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**ImageMagick: Policy Bypass can trigger out-of-Memory condition**
ImageMagick is free and open-source software used for editing and manipulating digital images. Prior to versions 6.9.13-50 and 7.1.2-25, a missing check for maximum memory request in AcquireAlignedMemory could trigger an out-of-Memory condition. This issue has been patched in versions 6.9.13-50 and 7.1.2-25.

### References

- [https://github.com/ImageMagick/ImageMagick/security/advisories/GHSA-q62c-h75r-2xhc](https://github.com/ImageMagick/ImageMagick/security/advisories/GHSA-q62c-h75r-2xhc) (`x_refsource_CONFIRM`)

### Affected packages

- `imagemagick` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+imagemagick+in%3Atitle+-%3E+in%3Atitle))
  - 7.1.2-23@nixos-26.05
  - 7.1.2-23@nixos-unstable
- `imagemagickBig` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+imagemagickBig+in%3Atitle+-%3E+in%3Atitle))
  - 7.1.2-23@nixos-26.05
  - 7.1.2-23@nixos-unstable
- `imagemagick_light` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+imagemagick_light+in%3Atitle+-%3E+in%3Atitle))
  - 7.1.2-23@nixos-26.05
  - 7.1.2-23@nixos-unstable
Affected package maintainers: cc @dotlambda, @faukah, @rhendric

## [CVE-2026-53464](https://nvd.nist.gov/vuln/detail/CVE-2026-53464)

**4.0 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**ImageMagick: Memory Leak in wand option parser when providing invalid arguments**
ImageMagick is free and open-source software used for editing and manipulating digital images. Prior to version 7.1.2-25, when providing invalid options to the wand option parser a small memory leak will occur. This issue has been patched in version 7.1.2-25.

### References

- [https://github.com/ImageMagick/ImageMagick/security/advisories/GHSA-j989-f892-2335](https://github.com/ImageMagick/ImageMagick/security/advisories/GHSA-j989-f892-2335) (`x_refsource_CONFIRM`)

### Affected packages

- `imagemagick` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+imagemagick+in%3Atitle+-%3E+in%3Atitle))
  - 7.1.2-23@nixos-26.05
  - 7.1.2-23@nixos-unstable
- `imagemagickBig` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+imagemagickBig+in%3Atitle+-%3E+in%3Atitle))
  - 7.1.2-23@nixos-26.05
  - 7.1.2-23@nixos-unstable
- `imagemagick_light` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+imagemagick_light+in%3Atitle+-%3E+in%3Atitle))
  - 7.1.2-23@nixos-26.05
  - 7.1.2-23@nixos-unstable
Affected package maintainers: cc @dotlambda, @faukah, @rhendric

## [CVE-2026-53463](https://nvd.nist.gov/vuln/detail/CVE-2026-53463)

**4.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**ImageMagick: Null Pointer Dereference in distort operation when passing incorrect arguments**
ImageMagick is free and open-source software used for editing and manipulating digital images. Prior to versions 6.9.13-50 and 7.1.2-25, when passing incorrect arguments in the distort operation a null pointer deference will occur. This issue has been patched in versions 6.9.13-50 and 7.1.2-25.

### References

- [https://github.com/ImageMagick/ImageMagick/security/advisories/GHSA-p9rq-q46c-g4x6](https://github.com/ImageMagick/ImageMagick/security/advisories/GHSA-p9rq-q46c-g4x6) (`x_refsource_CONFIRM`)

### Affected packages

- `imagemagick` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+imagemagick+in%3Atitle+-%3E+in%3Atitle))
  - 7.1.2-23@nixos-26.05
  - 7.1.2-23@nixos-unstable
- `imagemagickBig` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+imagemagickBig+in%3Atitle+-%3E+in%3Atitle))
  - 7.1.2-23@nixos-26.05
  - 7.1.2-23@nixos-unstable
- `imagemagick_light` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+imagemagick_light+in%3Atitle+-%3E+in%3Atitle))
  - 7.1.2-23@nixos-26.05
  - 7.1.2-23@nixos-unstable
Affected package maintainers: cc @dotlambda, @faukah, @rhendric

## [CVE-2026-53461](https://nvd.nist.gov/vuln/detail/CVE-2026-53461)

**7.5 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**ImageMagick: Out-of-bounds write in ICON decoder due to incorrect loop**
ImageMagick is free and open-source software used for editing and manipulating digital images. Prior to versions 6.9.13-50 and 7.1.2-25, an incorrect loop in the ICON decoder can result in an out of bounds heap write resulting in a crash. This issue has been patched in versions 6.9.13-50 and 7.1.2-25.

### References

- [https://github.com/ImageMagick/ImageMagick/security/advisories/GHSA-g22q-f7gc-5jhr](https://github.com/ImageMagick/ImageMagick/security/advisories/GHSA-g22q-f7gc-5jhr) (`x_refsource_CONFIRM`)

### Affected packages

- `imagemagick` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+imagemagick+in%3Atitle+-%3E+in%3Atitle))
  - 7.1.2-23@nixos-26.05
  - 7.1.2-23@nixos-unstable
- `imagemagickBig` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+imagemagickBig+in%3Atitle+-%3E+in%3Atitle))
  - 7.1.2-23@nixos-26.05
  - 7.1.2-23@nixos-unstable
- `imagemagick_light` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+imagemagick_light+in%3Atitle+-%3E+in%3Atitle))
  - 7.1.2-23@nixos-26.05
  - 7.1.2-23@nixos-unstable
Affected package maintainers: cc @dotlambda, @faukah, @rhendric

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/530642
