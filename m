From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Weblate: Arbitrary File Read via Symlink
Date: Thu, 16 Apr 2026 07:48:48 +0000
Message-ID: <510511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510511
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-34242](https://nvd.nist.gov/vuln/detail/CVE-2026-34242)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1129)
- affected package maintainers: cc @erictapen

## Description

Weblate is a web based localization tool. In versions prior to 5.17, the ZIP download feature didn't verify downloaded files, potentially  following symlinks outside the repository. This issue has been fixed in version 5.17.

## References

- [https://github.com/WeblateOrg/weblate/security/advisories/GHSA-hv99-mxm5-q397](https://github.com/WeblateOrg/weblate/security/advisories/GHSA-hv99-mxm5-q397) (`x_refsource_CONFIRM`)
- [https://github.com/WeblateOrg/weblate/commit/5db3a2a2e047ecaab627a8731cd744a30b2f51d3](https://github.com/WeblateOrg/weblate/commit/5db3a2a2e047ecaab627a8731cd744a30b2f51d3) (`x_refsource_MISC`)

**7.7 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:C/C:H/I:N/A:N
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)

Affected packages
- `weblate` (5.15.1@nixos-25.11, 5.16.2@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/510511
