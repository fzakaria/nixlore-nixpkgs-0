From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ZITADEL 4.0.0 before 4.20.3 CSRF via Login V2 OTP Second Factor Setup
Date: Wed, 02 Dec 2026 14:38:24 +0000
Message-ID: <596648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596648
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3778)

## [CVE-2026-140410](https://tracker.security.nixos.org/suggestions/by-id/83068) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-140410))

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:P/VC:N/VI:L/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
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

**ZITADEL 4.0.0 before 4.20.3 CSRF via Login V2 OTP Second Factor Setup**
ZITADEL from 4.0.0 before 4.20.3 contains a cross-site request forgery vulnerability in the hosted Login V2 UI that adds OTP-Email or OTP-SMS factors on page load. Attackers can lure signed-in users into opening a setup link to enroll weaker second factors without confirmation, weakening their authentication setup.

### References

- [GitHub Security Advisory (GHSA-9vfg-mj6p-vwjc)](https://github.com/zitadel/zitadel/security/advisories/GHSA-9vfg-mj6p-vwjc) (`vendor-advisory`)
- [VulnCheck Advisory: ZITADEL 4.0.0 before 4.20.3 CSRF via Login V2 OTP Second Factor Setup](https://www.vulncheck.com/advisories/zitadel-4.0.0-before-4.20.3-csrf-via-login-v2-otp-second-factor-setup) (`third-party-advisory`)

## Affected packages

- `zitadel` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+zitadel+in%3Atitle))
  - 2.71.7@master
  - 2.71.7@release-26.05
  - 2.71.7@release-26.11

## Affected package maintainers

@nrabulinski

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/596648
