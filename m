From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Stored XSS vulnerability in Host navigator widget maintenance tooltip
Date: Thu, 07 May 2026 12:20:14 +0000
Message-ID: <517662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517662
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-23926](https://nvd.nist.gov/vuln/detail/CVE-2026-23926)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1426)
- affected package maintainers: cc @bstanderline, @mmahut

## Description

An authenticated (non-super) administrator can create a maintenance period with a JavaScript payload that is executed by any user that opens tooltip for that maintenance period in the Host navigator widget. This can allow the attacker to perform unauthorized actions depending on which user opens the tooltip.

## References

- https://support.zabbix.com/browse/ZBX-27758

Affected packages
- `zabbix70.web` (7.0.22@nixos-25.11, 7.0.25@nixos-unstable)
- `zabbix72.web` (7.2.15@nixos-25.11)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/517662
