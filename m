From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Weblate is vulnerable to XSS via crafted Markdown
Date: Fri, 08 May 2026 10:37:13 +0000
Message-ID: <518015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518015
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-44264](https://nvd.nist.gov/vuln/detail/CVE-2026-44264)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1438)
- affected package maintainers: cc @erictapen

## Description

Weblate is a web based localization tool. Prior to version 5.17.1, the Markdown renderer used in user comments and other user-provided content didn't properly sanitize some attributes. This issue has been patched in version 5.17.1.

## References

- [https://github.com/WeblateOrg/weblate/security/advisories/GHSA-5cmv-3rc4-7279](https://github.com/WeblateOrg/weblate/security/advisories/GHSA-5cmv-3rc4-7279) (`x_refsource_CONFIRM`)
- [https://github.com/WeblateOrg/weblate/pull/19259](https://github.com/WeblateOrg/weblate/pull/19259) (`x_refsource_MISC`)
- [https://github.com/WeblateOrg/weblate/commit/85abc9df88b7464f4c0e794aef752e45f4230f75](https://github.com/WeblateOrg/weblate/commit/85abc9df88b7464f4c0e794aef752e45f4230f75) (`x_refsource_MISC`)

**4.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:N/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

Affected packages
- `weblate` (5.15.1@nixos-25.11, 5.17@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/518015
