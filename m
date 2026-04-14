From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KeePassXC OpenSSL Configuration Uncontrolled Search Path Element Local Privilege Escalation Vulnerability
Date: Tue, 14 Apr 2026 11:19:22 +0000
Message-ID: <509899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509899
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-4158](https://nvd.nist.gov/vuln/detail/CVE-2026-4158)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1078)
- affected package maintainers: cc @ryand56, @SigmaSquadron

## Description

KeePassXC OpenSSL Configuration Uncontrolled Search Path Element Local Privilege Escalation Vulnerability. This vulnerability allows local attackers to escalate privileges on affected installations of KeePassXC. An attacker must first obtain the ability to execute low-privileged code on the target system in order to exploit this vulnerability.

The specific flaw exists within the configuration of OpenSSL. The product loads configuration from an unsecured location. An attacker can leverage this vulnerability to escalate privileges and execute arbitrary code in the context of KeePassXC when run by a target user on the system. Was ZDI-CAN-29156.

## References

- [ZDI-26-215](https://www.zerodayinitiative.com/advisories/ZDI-26-215/) (`x_research-advisory`)
- [vendor-provided URL](https://github.com/keepassxreboot/keepassxc/security/advisories/GHSA-4gr2-cr97-q9fx) (`vendor-advisory`)

Affected packages
- `keepassxc` (2.7.11@nixos-25.11, 2.7.12@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/509899
