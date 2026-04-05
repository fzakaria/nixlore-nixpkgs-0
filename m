From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?An_issue_was_discovered_in_MariaDB_Server_before_11.4.10,_11.5.?= =?utf-8?q?x_=E2=80=A6?=
Date: Sun, 05 Apr 2026 19:10:00 +0000
Message-ID: <507035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507035
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-35549](https://nvd.nist.gov/vuln/detail/CVE-2026-35549)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0951)
- affected package maintainers: cc @Conni2461, @dasJ, @thoughtpolice, @helsinki-Jo

## Description

An issue was discovered in MariaDB Server before 11.4.10, 11.5.x through 11.8.x before 11.8.6, and 12.x before 12.2.2. If the caching_sha2_password authentication plugin is installed, and some user accounts are configured to use it, a large packet can crash the server because sha256_crypt_r uses alloca.

## References

- https://jira.mariadb.org/browse/MDEV-38365

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:N/I:N/A:H
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)

Affected packages
- `mariadb` (11.4.8@nixos-25.11, 11.4.9@nixos-unstable)
- `mariadb_106` (10.6.23@nixos-25.11, 10.6.24@nixos-unstable)
- `mariadb_114` (11.4.8@nixos-25.11, 11.4.9@nixos-unstable)
- `mariadb_118` (11.8.3@nixos-25.11, 11.8.5@nixos-unstable)
- `mariadb_1011` (10.11.14@nixos-25.11, 10.11.15@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/507035
