From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenFeature evaluation API reads input data with no bounds
Date: Tue, 31 Mar 2026 11:52:04 +0000
Message-ID: <505291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505291
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-27880](https://nvd.nist.gov/vuln/detail/CVE-2026-27880)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0850)
- affected package maintainers: cc @Frostman, @globin, @fpletz, @offlinehacker, @Ma27, @WilliButz, @ryan4yin

## Description

The OpenFeature feature toggle evaluation endpoint reads unbounded values into memory, which can cause out-of-memory crashes.

**7.5 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)

Affected packages
- `grafana` (12.3.5@nixos-25.11, 12.4.1@nixos-unstable)

## Additional comment
```
https://grafana.com/security/security-advisories/cve-2026-27880
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/505291
