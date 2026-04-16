From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Weblate: JavaScript localization CDN add-on allows arbitrary local file read outside the repository
Date: Thu, 16 Apr 2026 07:49:01 +0000
Message-ID: <510519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510519
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-33220](https://nvd.nist.gov/vuln/detail/CVE-2026-33220)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1136)
- affected package maintainers: cc @erictapen

## Description

Weblate is a web based localization tool. In versions prior to 5.17, the translation memory API exposed unintended endpoints, which in turn didn't perform proper access control. This issue has been fixed in version 5.17. If developers are unable to update immediately, they can disable this feature as the CDN add-on is not enabled by default.

## References

- [https://github.com/WeblateOrg/weblate/security/advisories/GHSA-mqph-7h49-hqfm](https://github.com/WeblateOrg/weblate/security/advisories/GHSA-mqph-7h49-hqfm) (`x_refsource_CONFIRM`)
- [https://github.com/WeblateOrg/weblate/pull/18516](https://github.com/WeblateOrg/weblate/pull/18516) (`x_refsource_MISC`)

**6.8 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:R/S:C/C:H/I:N/A:N
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)

Affected packages
- `weblate` (5.15.1@nixos-25.11, 5.16.2@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/510519
