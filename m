From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Grafana Testdata datasource can issue unbounded memory allocations
Date: Tue, 31 Mar 2026 11:51:47 +0000
Message-ID: <505287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505287
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-28375](https://nvd.nist.gov/vuln/detail/CVE-2026-28375)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0846)
- affected package maintainers: cc @Frostman, @globin, @fpletz, @offlinehacker, @Ma27, @WilliButz, @ryan4yin

## Description

A testdata data-source can be used to trigger out-of-memory crashes in Grafana.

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
- `grafana` (12.3.5@nixos-25.11, 12.4.1@nixos-unstable)

## Additional comment
```
https://grafana.com/security/security-advisories/cve-2026-28375
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/505287
