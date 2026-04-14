From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GIMP XPM File Parsing Integer Overflow Remote Code Execution Vulnerability
Date: Tue, 14 Apr 2026 11:24:12 +0000
Message-ID: <509912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509912
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-4154](https://nvd.nist.gov/vuln/detail/CVE-2026-4154)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1091)
- affected package maintainers: cc @jtojnar

## Description

GIMP XPM File Parsing Integer Overflow Remote Code Execution Vulnerability. This vulnerability allows remote attackers to execute arbitrary code on affected installations of GIMP. User interaction is required to exploit this vulnerability in that the target must visit a malicious page or open a malicious file.

The specific flaw exists within the parsing of XPM files. The issue results from the lack of proper validation of user-supplied data, which can result in an integer overflow before allocating a buffer. An attacker can leverage this vulnerability to execute code in the context of the current process. Was ZDI-CAN-28901.

## References

- [ZDI-26-221](https://www.zerodayinitiative.com/advisories/ZDI-26-221/) (`x_research-advisory`)
- [vendor-provided URL](https://gitlab.gnome.org/GNOME/gimp/-/commit/2e7ed91793792d9e980b2df4c829e9aa60459253) (`vendor-advisory`)

Affected packages
- `gimp` (3.0.4@nixos-25.11, 3.0.8@nixos-unstable)
- `gimp2` (2.10.38@nixos-25.11, 2.10.38@nixos-unstable)
- `gimp3` (3.0.4@nixos-25.11, 3.0.8@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/509912
