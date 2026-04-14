From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NoMachine External Control of File Path Arbitrary File Deletion Vulnerability
Date: Tue, 14 Apr 2026 11:23:28 +0000
Message-ID: <509904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509904
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-5053](https://nvd.nist.gov/vuln/detail/CVE-2026-5053)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1083)
- affected package maintainers: cc @talyz

## Description

NoMachine External Control of File Path Arbitrary File Deletion Vulnerability. This vulnerability allows local attackers to delete arbitrary files on affected installations of NoMachine. An attacker must first obtain the ability to execute low-privileged code on the target system in order to exploit this vulnerability.

The specific flaw exists within the handling of environment variables. The issue results from the lack of proper validation of a user-supplied path prior to using it in file operations. An attacker can leverage this vulnerability to delete files in the context of root. Was ZDI-CAN-28644.

## References

- [ZDI-26-247](https://www.zerodayinitiative.com/advisories/ZDI-26-247/) (`x_research-advisory`)

Affected packages
- `nomachine-client` (9.2.18@nixos-25.11, 9.2.18@nixos-unstable)

## Additional comment
```
https://kb.nomachine.com/SU03X00271
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/509904
