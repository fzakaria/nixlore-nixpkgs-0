From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NoMachine Uncontrolled Search Path Element Local Privilege Escalation Vulnerability
Date: Tue, 14 Apr 2026 11:23:24 +0000
Message-ID: <509902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509902
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-5055](https://nvd.nist.gov/vuln/detail/CVE-2026-5055)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1081)
- affected package maintainers: cc @talyz

## Description

NoMachine Uncontrolled Search Path Element Local Privilege Escalation Vulnerability. This vulnerability allows local attackers to escalate privileges on affected installations of NoMachine.  An attacker must first obtain the ability to execute low-privileged code on the target system in order to exploit this vulnerability.

The specific flaw exists within the NoMachine Device Server. The product loads a library from an unsecured location. An attacker can leverage this vulnerability to escalate privileges and execute arbitrary code in the context of SYSTEM. Was ZDI-CAN-28494.

## References

- [ZDI-26-249](https://www.zerodayinitiative.com/advisories/ZDI-26-249/) (`x_research-advisory`)

Affected packages
- `nomachine-client` (9.2.18@nixos-25.11, 9.2.18@nixos-unstable)

## Additional comment
```
https://kb.nomachine.com/SU03X00271
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/509902
