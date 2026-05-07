From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Stored XSS vulnerability in the Item history/Plain text widget
Date: Thu, 07 May 2026 12:19:54 +0000
Message-ID: <517658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517658
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-23928](https://nvd.nist.gov/vuln/detail/CVE-2026-23928)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1422)
- affected package maintainers: cc @mmahut, @bstanderline

## Description

The Item history widget (in Zabbix 7.0+) or the Plain text widget (in Zabbix 6.0) can execute injected JavaScript when HTML display is enabled. This can allow an attacker to perform unauthorized actions depending on which user opens a dashboard containing these widgets. The malicious JavaScript would have to come from a monitored host controlled by the attacker. Note: the Item history widget is a replacement for the Plain text widget since Zabbix 7.0.

## References

- https://support.zabbix.com/browse/ZBX-27760

Affected packages
- `zabbix.web` (6.0.43@nixos-25.11, 6.0.45@nixos-unstable)
- `zabbix60.web` (6.0.43@nixos-25.11, 6.0.45@nixos-unstable)
- `zabbix70.web` (7.0.22@nixos-25.11, 7.0.25@nixos-unstable)
- `zabbix72.web` (7.2.15@nixos-25.11)
- `zabbix74.web` (7.4.6@nixos-25.11, 7.4.9@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/517658
