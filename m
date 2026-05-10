From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: yard: Possible arbitrary path traversal and file access via yard server
Date: Sun, 10 May 2026 22:41:45 +0000
Message-ID: <518870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518870
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-41493](https://nvd.nist.gov/vuln/detail/CVE-2026-41493)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1471)

## Description

YARD is a Ruby Documentation tool. Prior to version 0.9.42, a path traversal vulnerability was discovered in YARD when using yard server to serve documentation. This bug would allow unsanitized HTTP requests to access arbitrary files on the machine of a yard server host under certain conditions. This issue has been patched in version 0.9.42.

## References

- [https://github.com/lsegal/yard/security/advisories/GHSA-3jfp-46x4-xgfj](https://github.com/lsegal/yard/security/advisories/GHSA-3jfp-46x4-xgfj) (`x_refsource_CONFIRM`)
- [https://github.com/lsegal/yard/releases/tag/v0.9.42](https://github.com/lsegal/yard/releases/tag/v0.9.42) (`x_refsource_MISC`)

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

Affected packages
- `rubyPackages.yard` (0.9.37@nixos-25.11, 0.9.37@nixos-unstable)
- `rubyPackages_3_3.yard` (0.9.37@nixos-25.11, 0.9.37@nixos-unstable)
- `rubyPackages_3_4.yard` (0.9.37@nixos-25.11, 0.9.37@nixos-unstable)
- `rubyPackages_4_0.yard` (0.9.37@nixos-25.11, 0.9.37@nixos-unstable)

## Additional comment
```
https://github.com/lsegal/yard/releases/tag/v0.9.42
https://github.com/lsegal/yard/security/advisories/GHSA-3jfp-46x4-xgfj
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/518870
