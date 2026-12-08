From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kotlin: security issues < 2.5.0
Date: Tue, 08 Dec 2026 14:02:30 +0000
Message-ID: <599279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599279
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3803)

## [CVE-2026-135282](https://tracker.security.nixos.org/suggestions/by-id/83252) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-135282))

**6.7 MEDIUM** | CVSS:3.1/AV:L/AC:H/PR:H/UI:N/S:C/C:H/I:L/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): High (H)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): Low (L)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): High (H)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): Low (L)

**In JetBrains Kotlin before 2.5.0 code execution was possible via …**
In JetBrains Kotlin before 2.5.0 code execution was possible via unsafe deserialization of KAPT classpath snapshots

### References

- https://www.jetbrains.com/privacy-security/issues-fixed/

## [CVE-2026-135283](https://tracker.security.nixos.org/suggestions/by-id/83487) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-135283))

**5.3 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:R/S:U/C:N/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**In JetBrains Kotlin before 2.5.0 path traversal was possible when …**
In JetBrains Kotlin before 2.5.0 path traversal was possible when unpacking the Kotlin/Native distribution

### References

- https://www.jetbrains.com/privacy-security/issues-fixed/

## [CVE-2026-135285](https://tracker.security.nixos.org/suggestions/by-id/83545) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-135285))

**4.2 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:R/S:U/C:N/I:L/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): Low (L)

**In JetBrains Kotlin before 2.5.0 path traversal was possible via …**
In JetBrains Kotlin before 2.5.0 path traversal was possible via package names of Kotlin/JS libraries

### References

- https://www.jetbrains.com/privacy-security/issues-fixed/

## [CVE-2026-135284](https://tracker.security.nixos.org/suggestions/by-id/83621) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-135284))

**8.1 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:U/C:N/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**In JetBrains Kotlin before 2.5.0 path traversal was possible via …**
In JetBrains Kotlin before 2.5.0 path traversal was possible via Kotlin Multiplatform dependency metadata

### References

- https://www.jetbrains.com/privacy-security/issues-fixed/

## Affected packages

- `kotlin` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+kotlin+in%3Atitle))
  - 2.5.0@master
  - 2.3.21@release-26.05
  - 2.4.21@release-26.11

## Affected package maintainers

@SubhrajyotiSen

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599279
