From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PRSD detection denial of service
Date: Thu, 23 Apr 2026 09:33:44 +0000
Message-ID: <512704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512704
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-33597](https://nvd.nist.gov/vuln/detail/CVE-2026-33597)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1233)
- affected package maintainers: cc @jojosch

## Description

PRSD detection denial of service

## References

- https://www.dnsdist.org/security-advisories/powerdns-advisory-for-dnsdist-2026-04.html

**3.7 LOW** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:N/I:N/A:L
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)

Affected packages
- `dnsdist` (1.9.12@nixos-25.11, 2.0.3@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/512704
