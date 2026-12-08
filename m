From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: siyuan: security issues < 3.8.11
Date: Tue, 08 Dec 2026 15:54:47 +0000
Message-ID: <599412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599412
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3890)

## [CVE-2026-145076](https://tracker.security.nixos.org/suggestions/by-id/85606) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-145076))

**6.9 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:L/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): None (N)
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

**SiYuan before 3.8.11 Information Disclosure via getRecentDocs Publish Reader API**
SiYuan before 3.8.11 contains an information disclosure vulnerability that allows anonymous publish visitors to read workspace document activity timestamps via the getRecentDocs endpoint. Attackers can send POST requests to /api/storage/getRecentDocs through a publish service with authentication disabled to learn when users viewed, opened, or closed visible documents.

### References

- [GitHub Security Advisory (GHSA-rxmp-mffv-3g79)](https://github.com/siyuan-note/siyuan/security/advisories/GHSA-rxmp-mffv-3g79) (`vendor-advisory`)
- [VulnCheck Advisory: SiYuan before 3.8.11 Information Disclosure via getRecentDocs Publish Reader API](https://www.vulncheck.com/advisories/siyuan-before-3.8.11-information-disclosure-via-getrecentdocs-publish-reader-api) (`third-party-advisory`)

## [CVE-2026-145074](https://tracker.security.nixos.org/suggestions/by-id/85806) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-145074))

**7.1 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:H/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): None (N)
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

**SiYuan before 3.8.11 Publish-Password Throttle Reset via authFilePublishAccess**
SiYuan before 3.8.11 contains an improper restriction of authentication attempts that allows authenticated publish Readers to reset password-guessing throttling by authenticating to another protected document. Attackers can alternate a known password for one document with guesses against another via authFilePublishAccess to obtain its publish cookie and read protected content through getDoc.

### References

- [GitHub Security Advisory (GHSA-82v2-rmqc-pprc)](https://github.com/siyuan-note/siyuan/security/advisories/GHSA-82v2-rmqc-pprc) (`exploit`, `vendor-advisory`)
- [Patch Commit](https://github.com/siyuan-note/siyuan/commit/16ae208693a0e0f6907434d81896a2022acc4b7f) (`patch`)
- [VulnCheck Advisory: SiYuan before 3.8.11 Publish-Password Throttle Reset via authFilePublishAccess](https://www.vulncheck.com/advisories/siyuan-before-3.8.11-publish-password-throttle-reset-via-authfilepublishaccess) (`third-party-advisory`)

## Affected packages

- `siyuan` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+siyuan+in%3Atitle))
  - 3.8.2@master
  - 3.7.3@release-26.05
  - 3.8.2@release-26.11

## Affected package maintainers

@L-Trump, @mtul0729, @TomaSajt

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599412
