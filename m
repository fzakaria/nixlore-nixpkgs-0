From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Agent 2 Oracle plugin TNS connection string injection via the 'service' parameter
Date: Thu, 07 May 2026 12:19:44 +0000
Message-ID: <517656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517656
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-23927](https://nvd.nist.gov/vuln/detail/CVE-2026-23927)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1420)
- affected package maintainers: cc @aanderse, @bstanderline

## Description

A user able to connect to Agent 2 can inject an Oracle TNS connection string via the 'service' parameter. This can lead to Agent 2 connecting to an attacker-controlled server and leaking Oracle database credentials if they are saved in a named session.

## References

- https://support.zabbix.com/browse/ZBX-27759

Affected packages
- `zabbix60.agent2` (agent2-6.0.43@nixos-25.11, agent2-6.0.45@nixos-unstable)
- `zabbix70.agent2` (agent2-7.0.22@nixos-25.11, agent2-7.0.25@nixos-unstable)
- `zabbix72.agent2` (agent2-7.2.15@nixos-25.11)
- `zabbix74.agent2` (agent2-7.4.6@nixos-25.11, agent2-7.4.9@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/517656
