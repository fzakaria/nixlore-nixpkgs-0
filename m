From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Insufficient validation of incoming notifies over TCP can lead to a denial of service in Recursor
Date: Tue, 13 Jan 2026 22:32:02 +0000
Message-ID: <479846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479846
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2025-59030](https://nvd.nist.gov/vuln/detail/CVE-2025-59030)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0012)
- affected package maintainers: cc @rnhmjoj

## Description

An attacker can trigger the removal of cached records by sending a NOTIFY query over TCP.

CVSS CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version: 3.1
- Attack vector (AV): NETWORK
- Attack complexity (AC): LOW
- Privileges required (PR): NONE
- User interaction (UI): NONE
- Scope (S): UNCHANGED
- Confidentiality impact (C): NONE
- Integrity impact (I): NONE
- Availability impact (A): HIGH

Affected packages
- `pdns-recursor` (5.2.6@nixos-25.05, 5.2.6@nixos-25.11, 5.2.6@nixos-unstable)

## Additional comment
```
Upstream advisory: https://docs.powerdns.com/recursor/security-advisories/powerdns-advisory-2025-08.html
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/479846
