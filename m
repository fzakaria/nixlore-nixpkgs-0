From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Weblate: Private Translation Enumeration via Screenshot API
Date: Fri, 08 May 2026 10:35:17 +0000
Message-ID: <518008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518008
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-44263](https://nvd.nist.gov/vuln/detail/CVE-2026-44263)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1433)
- affected package maintainers: cc @erictapen

## Description

Weblate is a web based localization tool. Prior to version 5.17.1, the screenshots, tasks, and component link API allowed for the enumeration of translations in a project inaccessible to the user. This issue has been patched in version 5.17.1.

## References

- [https://github.com/WeblateOrg/weblate/security/advisories/GHSA-gcg5-86jr-f7jg](https://github.com/WeblateOrg/weblate/security/advisories/GHSA-gcg5-86jr-f7jg) (`x_refsource_CONFIRM`)
- [https://github.com/WeblateOrg/weblate/pull/19258](https://github.com/WeblateOrg/weblate/pull/19258) (`x_refsource_MISC`)
- [https://github.com/WeblateOrg/weblate/commit/6cf892c7bd50b667a65a99d716a90694f7d9f203](https://github.com/WeblateOrg/weblate/commit/6cf892c7bd50b667a65a99d716a90694f7d9f203) (`x_refsource_MISC`)

**4.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

Affected packages
- `weblate` (5.15.1@nixos-25.11, 5.17@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/518008
