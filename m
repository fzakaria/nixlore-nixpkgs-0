From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wagtail: security issues < 7.4.2
Date: Fri, 03 Jul 2026 19:51:11 +0000
Message-ID: <538203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538203
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2053)

## [CVE-2026-54263](https://nvd.nist.gov/vuln/detail/CVE-2026-54263)

**7.3 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:R/S:U/C:H/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**Wagtail: Reflected XSS in dynamic image URL generator view**
Wagtail is an open source content management system built on Django. In versions prior to 7.0.8, 7.3.3 and 7.4.2, reflected cross-site scripting (XSS) vulnerability exists on the dynamic image URL generator view within the Wagtail admin interface. A user with a limited-permission editor account for the Wagtail admin could craft a URL that, when viewed by a user with higher privileges, could perform actions with that user's credentials. The vulnerability is present for all sites, even if they do not enable the dynamic image serve view. The vulnerability is not exploitable by an ordinary site visitor without access to the Wagtail admin. This issue has been fixed in versions 7.0.8, 7.3.3, and 7.4.2.

### References

- [https://github.com/wagtail/wagtail/security/advisories/GHSA-23m2-mghx-vqmf](https://github.com/wagtail/wagtail/security/advisories/GHSA-23m2-mghx-vqmf) (`x_refsource_CONFIRM`)

### Affected packages

- `python312Packages.wagtail` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python312Packages.wagtail+in%3Atitle+-%3E+in%3Atitle))
- `python313Packages.wagtail` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.wagtail+in%3Atitle+-%3E+in%3Atitle))
  - 7.4.1@nixos-26.05
  - 7.4.1@nixos-unstable
- `python314Packages.wagtail` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.wagtail+in%3Atitle+-%3E+in%3Atitle))
  - 7.4.1@nixos-26.05
  - 7.4.1@nixos-unstable
Affected package maintainers: cc @sephii

## [CVE-2026-54260](https://nvd.nist.gov/vuln/detail/CVE-2026-54260)

**4.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:N/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**Wagtail: Denial of service via unbounded filter specs in the image preview**
Wagtail is an open source content management system built on Django. In versions prior to 7.0.8, 7.3.3 and 7.4.2, an authenticated admin user can trigger expensive rendition processing with purposefully crafted filter specs resulting in potentially service degradation. The vulnerability is not exploitable by an ordinary site visitor without access to the Wagtail admin. This issue has been fixed in versions 7.0.8, 7.3.3, and 7.4.2.

### References

- [https://github.com/wagtail/wagtail/security/advisories/GHSA-f2p5-j6fg-5cxf](https://github.com/wagtail/wagtail/security/advisories/GHSA-f2p5-j6fg-5cxf) (`x_refsource_CONFIRM`)

### Affected packages

- `python312Packages.wagtail` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python312Packages.wagtail+in%3Atitle+-%3E+in%3Atitle))
- `python313Packages.wagtail` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.wagtail+in%3Atitle+-%3E+in%3Atitle))
  - 7.4.1@nixos-26.05
  - 7.4.1@nixos-unstable
- `python314Packages.wagtail` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.wagtail+in%3Atitle+-%3E+in%3Atitle))
  - 7.4.1@nixos-26.05
  - 7.4.1@nixos-unstable
Affected package maintainers: cc @sephii

## [CVE-2026-54259](https://nvd.nist.gov/vuln/detail/CVE-2026-54259)

**4.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Wagtail: Improper restriction handling on Documents and Images chosen endpoints**
Wagtail is an open source content management system built on Django. In versions prior to 7.0.8, 7.3.3 and 7.4.2, the Documents and Images chooser's chosen endpoint incorrectly listed items for which the user has not been granted choose permission. A user with access to the Wagtail admin could see the filename and name and URLs of documents and images in those collections. The vulnerability is not exploitable by an ordinary site visitor without access to the Wagtail admin. This issue has been fixed in versions 7.0.8, 7.3.3, and 7.4.2.

### References

- [https://github.com/wagtail/wagtail/security/advisories/GHSA-h54r-xq46-qwqm](https://github.com/wagtail/wagtail/security/advisories/GHSA-h54r-xq46-qwqm) (`x_refsource_CONFIRM`)

### Affected packages

- `python312Packages.wagtail` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python312Packages.wagtail+in%3Atitle+-%3E+in%3Atitle))
- `python313Packages.wagtail` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.wagtail+in%3Atitle+-%3E+in%3Atitle))
  - 7.4.1@nixos-26.05
  - 7.4.1@nixos-unstable
- `python314Packages.wagtail` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.wagtail+in%3Atitle+-%3E+in%3Atitle))
  - 7.4.1@nixos-26.05
  - 7.4.1@nixos-unstable
Affected package maintainers: cc @sephii

## [CVE-2026-54262](https://nvd.nist.gov/vuln/detail/CVE-2026-54262)

**4.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Wagtail: Pages translations can be created without page permissions when using simple_translation**
Wagtail is an open source content management system built on Django. In versions prior to 7.0.8, 7.3.3 and 7.4.2, a low-level user with the "Can submit translation" permission can create translations for any page, including those they do not have permissions for. This issue has been fixed in versions 7.0.8, 7.3.3, and 7.4.2.

### References

- [https://github.com/wagtail/wagtail/security/advisories/GHSA-8634-mr4j-r72c](https://github.com/wagtail/wagtail/security/advisories/GHSA-8634-mr4j-r72c) (`x_refsource_CONFIRM`)

### Affected packages

- `python312Packages.wagtail` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python312Packages.wagtail+in%3Atitle+-%3E+in%3Atitle))
- `python313Packages.wagtail` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.wagtail+in%3Atitle+-%3E+in%3Atitle))
  - 7.4.1@nixos-26.05
  - 7.4.1@nixos-unstable
- `python314Packages.wagtail` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.wagtail+in%3Atitle+-%3E+in%3Atitle))
  - 7.4.1@nixos-26.05
  - 7.4.1@nixos-unstable
Affected package maintainers: cc @sephii

## [CVE-2026-54261](https://nvd.nist.gov/vuln/detail/CVE-2026-54261)

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Wagtail: Improper permission handling in image preview**
Wagtail is an open source content management system built on Django. In versions prior to 7.0.8, 7.3.3 and 7.4.2, due to a missing permission check on the image preview endpoint, a user with access to the Wagtail admin can preview any image. The existing data of the image object itself is not exposed. The vulnerability is not exploitable by an ordinary site visitor without access to the Wagtail admin. This issue has been fixed in versions 7.0.8, 7.3.3, and 7.4.2.

### References

- [https://github.com/wagtail/wagtail/security/advisories/GHSA-r6p4-grq7-xm4m](https://github.com/wagtail/wagtail/security/advisories/GHSA-r6p4-grq7-xm4m) (`x_refsource_CONFIRM`)

### Affected packages

- `python312Packages.wagtail` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python312Packages.wagtail+in%3Atitle+-%3E+in%3Atitle))
- `python313Packages.wagtail` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.wagtail+in%3Atitle+-%3E+in%3Atitle))
  - 7.4.1@nixos-26.05
  - 7.4.1@nixos-unstable
- `python314Packages.wagtail` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.wagtail+in%3Atitle+-%3E+in%3Atitle))
  - 7.4.1@nixos-26.05
  - 7.4.1@nixos-unstable
Affected package maintainers: cc @sephii

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/538203
