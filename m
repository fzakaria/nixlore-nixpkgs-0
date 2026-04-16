From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Weblate: SSRF via the webhook add-on using unprotected fetch_url()
Date: Thu, 16 Apr 2026 07:48:41 +0000
Message-ID: <510509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510509
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-39845](https://nvd.nist.gov/vuln/detail/CVE-2026-39845)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1127)
- affected package maintainers: cc @erictapen

## Description

Weblate is a web based localization tool. In versions prior to 5.17, the webhook add-on did not utilize existing SSRF protections. This issue has been fixed in version 5.17. If developers are unable to update immediately, they can disable the webhook add-on as a workaround.

## References

- [https://github.com/WeblateOrg/weblate/security/advisories/GHSA-f8hv-g549-hwg2](https://github.com/WeblateOrg/weblate/security/advisories/GHSA-f8hv-g549-hwg2) (`x_refsource_CONFIRM`)
- [https://github.com/WeblateOrg/weblate/pull/18815](https://github.com/WeblateOrg/weblate/pull/18815) (`x_refsource_MISC`)

**4.1 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:H/UI:N/S:C/C:L/I:N/A:N
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): High (H)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)

Affected packages
- `weblate` (5.15.1@nixos-25.11, 5.16.2@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/510509
