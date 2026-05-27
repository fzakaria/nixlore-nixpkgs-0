From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Snipe-IT: XSS vulnerability in component notes
Date: Wed, 27 May 2026 10:05:05 +0000
Message-ID: <524776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524776
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-44831](https://nvd.nist.gov/vuln/detail/CVE-2026-44831)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1723)
- affected package maintainers: cc @yayayayaka

## Description

Snipe-IT is an IT asset/license management system. Prior to 8.4.1, users with component view access could be impacted by an unescaped notes column, resulting in cross-site scripting (XSS). This vulnerability is fixed in 8.4.1.

## References

- [https://github.com/grokability/snipe-it/security/advisories/GHSA-r42m-953q-6vjx](https://github.com/grokability/snipe-it/security/advisories/GHSA-r42m-953q-6vjx) (`x_refsource_CONFIRM`)
- [https://github.com/grokability/snipe-it/commit/28f493d84d057895fbb93b6570e7393a2c2fa438](https://github.com/grokability/snipe-it/commit/28f493d84d057895fbb93b6570e7393a2c2fa438) (`x_refsource_MISC`)

**4.8 MEDIUM** | CVSS:3.1/AV:A/AC:L/PR:L/UI:R/S:C/C:L/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Adjacent (A)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Changed (C)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Adjacent (A)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

Affected packages
- `snipe-it` (8.3.7@nixos-25.11, 8.4.1@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/524776
