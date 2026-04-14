From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NoMachine External Control of File Path Local Privilege Escalation Vulnerability
Date: Tue, 14 Apr 2026 11:23:43 +0000
Message-ID: <509910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509910
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-5054](https://nvd.nist.gov/vuln/detail/CVE-2026-5054)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1089)
- affected package maintainers: cc @talyz

## Description

NoMachine External Control of File Path Local Privilege Escalation Vulnerability. This vulnerability allows local attackers to escalate privileges on affected installations of NoMachine. An attacker must first obtain the ability to execute low-privileged code on the target system in order to exploit this vulnerability.

The specific flaw exists within the handling of command line parameters. The issue results from the lack of proper validation of a user-supplied path prior to using it in file operations. An attacker can leverage this vulnerability to escalate privileges and execute arbitrary code in the context of root. Was ZDI-CAN-28630.

## References

- [ZDI-26-248](https://www.zerodayinitiative.com/advisories/ZDI-26-248/) (`x_research-advisory`)

Affected packages
- `nomachine-client` (9.2.18@nixos-25.11, 9.2.18@nixos-unstable)

## Additional comment
```
https://kb.nomachine.com/SU03X00271
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/509910
