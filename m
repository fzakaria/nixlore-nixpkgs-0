From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pgvector buffer overflow in parallel HNSW index build
Date: Fri, 27 Feb 2026 11:41:29 +0000
Message-ID: <494745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494745
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-3172](https://nvd.nist.gov/vuln/detail/CVE-2026-3172)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0403)

## Description

Buffer overflow in parallel HNSW index build in pgvector 0.6.0 through 0.8.1 allows a database user to leak sensitive data from other relations or crash the database server.

CVSS CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:N/A:H
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): High (H)

Affected packages
- `postgresqlPackages.pgvector` (0.8.1@nixos-25.11, 0.8.1@nixos-unstable)
- `postgresql13Packages.pgvector`
- `postgresql14Packages.pgvector` (0.8.1@nixos-25.11, 0.8.1@nixos-unstable)
- `postgresql15Packages.pgvector` (0.8.1@nixos-25.11, 0.8.1@nixos-unstable)
- `postgresql16Packages.pgvector` (0.8.1@nixos-25.11, 0.8.1@nixos-unstable)
- `postgresql17Packages.pgvector` (0.8.1@nixos-25.11, 0.8.1@nixos-unstable)
- `postgresql18Packages.pgvector` (0.8.1@nixos-25.11, 0.8.1@nixos-unstable)

## Additional comment
```
Upstream advisory/issue: https://github.com/pgvector/pgvector/issues/959
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/494745
