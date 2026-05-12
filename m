From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wagtail: Improper restriction handling on Documents and Images API
Date: Tue, 12 May 2026 11:45:51 +0000
Message-ID: <519367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519367
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-44201](https://nvd.nist.gov/vuln/detail/CVE-2026-44201)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1508)
- affected package maintainers: cc @sephii

## Description

Wagtail is an open source content management system built on Django. Prior to 7.0.7, 7.3.2, and 7.4, the Documents and Images API incorrectly listed items in private collections. A user with access to the API could see the filename and name of documents and images in private collections. This vulnerability is fixed in 7.0.7, 7.3.2, and 7.4.

## References

- [https://github.com/wagtail/wagtail/security/advisories/GHSA-p5gm-92h4-6pv6](https://github.com/wagtail/wagtail/security/advisories/GHSA-p5gm-92h4-6pv6) (`x_refsource_CONFIRM`)

**5.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

Affected packages
- `python312Packages.wagtail` (7.2.2@nixos-25.11)
- `python313Packages.wagtail` (7.2.2@nixos-25.11, 7.3@nixos-unstable)
- `python314Packages.wagtail` (7.3@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/519367
