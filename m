From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GIMP PGM File Parsing Uninitialized Memory Remote Code Execution Vulnerability
Date: Thu, 26 Feb 2026 11:01:23 +0000
Message-ID: <494328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494328
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-2044](https://nvd.nist.gov/vuln/detail/CVE-2026-2044)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0317)
- affected package maintainers: cc @jtojnar

## Description

GIMP PGM File Parsing Uninitialized Memory Remote Code Execution Vulnerability. This vulnerability allows remote attackers to execute arbitrary code on affected installations of GIMP. User interaction is required to exploit this vulnerability in that the target must visit a malicious page or open a malicious file.

The specific flaw exists within the parsing of PGM files. The issue results from the lack of proper initialization of memory prior to accessing it. An attacker can leverage this vulnerability to execute code in the context of the current process. Was ZDI-CAN-28158.

Affected packages
- `gimp` (3.0.4@nixos-25.11, 3.0.6@nixos-unstable)
- `gimp2` (2.10.38@nixos-25.11, 2.10.38@nixos-unstable)
- `gimp3` (3.0.4@nixos-25.11, 3.0.6@nixos-unstable)

## Additional comment
```
Upstream issue: https://gitlab.gnome.org/GNOME/gimp/-/issues/15287
Upstream patches:
* https://gitlab.gnome.org/GNOME/gimp/-/commit/112a5e038f0646eae5ae314988ec074433d2b365 (master)
* https://gitlab.gnome.org/GNOME/gimp/-/commit/3b5f9ec2b4c03cf4a51a5414f2793844c26747e5 (gimp-3-0)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/494328
