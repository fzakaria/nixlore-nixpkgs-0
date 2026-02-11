From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kanboard is missing authorization check in getSwimlane API allows cross-project data access
Date: Wed, 11 Feb 2026 08:12:23 +0000
Message-ID: <489347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489347
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-25530](https://nvd.nist.gov/vuln/detail/CVE-2026-25530)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0223)
- affected package maintainers: cc @yzx9

## Description

Kanboard is project management software focused on Kanban methodology. Prior to 1.2.50, the getSwimlane API method lacks project-level authorization, allowing authenticated users to access swimlane data from projects they cannot access. This vulnerability is fixed in 1.2.50.

CVSS CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:L/I:N/A:N
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)

Affected packages
- `kanboard` (1.2.49@nixos-25.11, 1.2.49@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/kanboard/kanboard/security/advisories/GHSA-6rxw-vvvj-r93q
Upstream patch: https://github.com/kanboard/kanboard/commit/c3d8d20e05322b09e036fed7afb57194d624a414
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/489347
