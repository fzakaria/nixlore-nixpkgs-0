From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: aws-sdk-cpp: security issues < 1.11.861
Date: Thu, 13 Aug 2026 07:26:45 +0000
Message-ID: <552159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/552159
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org//issues/NIXPKGS-2026-2402)

## [CVE-2026-19642](https://nvd.nist.gov/vuln/detail/CVE-2026-19642)

**6.0 MEDIUM** | CVSS:4.0/AV:N/AC:H/AT:P/PR:L/UI:N/VC:N/VI:L/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
- Modified Vulnerable System Impact Availability (MVA): High (H)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
- Modified Subsequent System Impact Integrity (MSI): Negligible (N)
- Modified Subsequent System Impact Availability (MSA): Negligible (N)
- Safety (S): Not Defined (X)
- Automatable (AU): Not Defined (X)
- Recovery (R): Not Defined (X)
- Value Density (V): Not Defined (X)
- Vulnerability Response Effort (RE): Not Defined (X)
- Provider Urgency (U): Not Defined (X)
- Confidentiality Req. (CR): Not Defined (X)
- Integrity Req. (IR): Not Defined (X)
- Availability Req. (AR): Not Defined (X)
- Exploit Maturity (E): Not Defined (X)

**Out-of-bounds write in the Base64 decoder in Amazon aws-sdk-cpp**
An out-of-bounds write issue in the Base64 decoder in Amazon aws-sdk-cpp before 1.11.862 might allow a remote authenticated user to cause a crash or heap memory corruption in an application that processes crafted Base64-encoded input.

To remediate this issue, users should upgrade to version 1.11.862.

### References

- https://github.com/aws/aws-sdk-cpp/releases/tag/1.11.862 (`patch`, `release-notes`)
- https://aws.amazon.com/security/security-bulletins/2026-080-aws/ (`vendor-advisory`)
- https://github.com/aws/aws-sdk-cpp/security/advisories/GHSA-wxx3-prfc-69xx (`release-notes`)

### Affected packages

- `aws-sdk-cpp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+aws-sdk-cpp+in%3Atitle+-%3E+in%3Atitle))
  - 1.11.647@nixos-26.05
  - 1.11.647@nixos-unstable
- `nixDependencies.aws-sdk-cpp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+nixDependencies.aws-sdk-cpp+in%3Atitle+-%3E+in%3Atitle))
  - 1.11.647@nixos-26.05
  - 1.11.647@nixos-unstable
- `lixPackageSets.git.aws-sdk-cpp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+lixPackageSets.git.aws-sdk-cpp+in%3Atitle+-%3E+in%3Atitle))
  - 1.11.647@nixos-26.05
  - 1.11.647@nixos-unstable
- `lixPackageSets.latest.aws-sdk-cpp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+lixPackageSets.latest.aws-sdk-cpp+in%3Atitle+-%3E+in%3Atitle))
  - 1.11.647@nixos-26.05
  - 1.11.647@nixos-unstable
- `lixPackageSets.stable.aws-sdk-cpp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+lixPackageSets.stable.aws-sdk-cpp+in%3Atitle+-%3E+in%3Atitle))
  - 1.11.647@nixos-26.05
  - 1.11.647@nixos-unstable
- `lixPackageSets.lix_2_94.aws-sdk-cpp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+lixPackageSets.lix_2_94.aws-sdk-cpp+in%3Atitle+-%3E+in%3Atitle))
  - 1.11.647@nixos-26.05
  - 1.11.647@nixos-unstable
- `lixPackageSets.lix_2_95.aws-sdk-cpp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+lixPackageSets.lix_2_95.aws-sdk-cpp+in%3Atitle+-%3E+in%3Atitle))
  - 1.11.647@nixos-26.05
  - 1.11.647@nixos-unstable

## [CVE-2026-19643](https://nvd.nist.gov/vuln/detail/CVE-2026-19643)

**6.0 MEDIUM** | CVSS:4.0/AV:N/AC:H/AT:P/PR:L/UI:N/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): High (H)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
- Modified Subsequent System Impact Integrity (MSI): Negligible (N)
- Modified Subsequent System Impact Availability (MSA): Negligible (N)
- Safety (S): Not Defined (X)
- Automatable (AU): Not Defined (X)
- Recovery (R): Not Defined (X)
- Value Density (V): Not Defined (X)
- Vulnerability Response Effort (RE): Not Defined (X)
- Provider Urgency (U): Not Defined (X)
- Confidentiality Req. (CR): Not Defined (X)
- Integrity Req. (IR): Not Defined (X)
- Availability Req. (AR): Not Defined (X)
- Exploit Maturity (E): Not Defined (X)

**Out-of-bounds read in the Base64 decoder in Amazon aws-sdk-cpp on signed-char platforms**
An out-of-bounds read issue in the Base64 decoder in Amazon aws-sdk-cpp before 1.11.862, on some platforms, might allow a remote authenticated user to crash an application that processes crafted Base64-encoded input.

To remediate this issue, users should upgrade to version 1.11.862.

### References

- https://github.com/aws/aws-sdk-cpp/releases/tag/1.11.862 (`patch`, `release-notes`)
- https://aws.amazon.com/security/security-bulletins/2026-080-aws/ (`vendor-advisory`)
- https://github.com/aws/aws-sdk-cpp/security/advisories/GHSA-mxm9-xpf9-x66x (`release-notes`)

### Affected packages

- `aws-sdk-cpp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+aws-sdk-cpp+in%3Atitle+-%3E+in%3Atitle))
  - 1.11.647@nixos-26.05
  - 1.11.647@nixos-unstable
- `nixDependencies.aws-sdk-cpp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+nixDependencies.aws-sdk-cpp+in%3Atitle+-%3E+in%3Atitle))
  - 1.11.647@nixos-26.05
  - 1.11.647@nixos-unstable
- `lixPackageSets.git.aws-sdk-cpp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+lixPackageSets.git.aws-sdk-cpp+in%3Atitle+-%3E+in%3Atitle))
  - 1.11.647@nixos-26.05
  - 1.11.647@nixos-unstable
- `lixPackageSets.latest.aws-sdk-cpp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+lixPackageSets.latest.aws-sdk-cpp+in%3Atitle+-%3E+in%3Atitle))
  - 1.11.647@nixos-26.05
  - 1.11.647@nixos-unstable
- `lixPackageSets.stable.aws-sdk-cpp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+lixPackageSets.stable.aws-sdk-cpp+in%3Atitle+-%3E+in%3Atitle))
  - 1.11.647@nixos-26.05
  - 1.11.647@nixos-unstable
- `lixPackageSets.lix_2_94.aws-sdk-cpp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+lixPackageSets.lix_2_94.aws-sdk-cpp+in%3Atitle+-%3E+in%3Atitle))
  - 1.11.647@nixos-26.05
  - 1.11.647@nixos-unstable
- `lixPackageSets.lix_2_95.aws-sdk-cpp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+lixPackageSets.lix_2_95.aws-sdk-cpp+in%3Atitle+-%3E+in%3Atitle))
  - 1.11.647@nixos-26.05
  - 1.11.647@nixos-unstable

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/552159
