From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Moodle: moodle: remote code execution via insufficient restore input validation
Date: Mon, 26 Jan 2026 12:11:36 +0000
Message-ID: <483970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483970
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2025-67847](https://nvd.nist.gov/vuln/detail/CVE-2025-67847)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0088)
- affected package maintainers: cc @freezeboy, @kmein

## Description

A flaw was found in Moodle. An attacker with access to the restore interface could trigger server-side execution of arbitrary code. This is due to insufficient validation of restore input, which leads to unintended interpretation by core restore routines. Successful exploitation could result in a full compromise of the Moodle application.

CVSS CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:H/A:H
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)

Affected packages
- `moodle` (5.0@nixos-25.05, 5.0.2@nixos-unstable)

## Additional comment
```
Upstream advisory: https://moodle.org/mod/forum/discuss.php?d=471297#p1892199
Upstream patch: https://github.com/moodle/moodle/commit/1e7ff52667b88025ac919dbd84ee6a81dcc3166b
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/483970
