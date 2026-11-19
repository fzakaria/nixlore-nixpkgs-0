From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KiCad Altium SCHLIB File Parsing Out-Of-Bounds Write Remote Code Execution Vulnerability
Date: Thu, 19 Nov 2026 11:01:58 +0000
Message-ID: <590361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590361
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3525)

## [CVE-2026-126970](https://tracker.security.nixos.org/suggestions/by-id/73429) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-126970))

**7.8 HIGH** | CVSS:3.0/AV:L/AC:L/PR:N/UI:R/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**KiCad Altium SCHLIB File Parsing Out-Of-Bounds Write Remote Code Execution Vulnerability**
KiCad Altium SCHLIB File Parsing Out-Of-Bounds Write Remote Code Execution Vulnerability. This vulnerability allows remote attackers to execute arbitrary code on affected installations of KiCad. User interaction is required to exploit this vulnerability in that the target must visit a malicious page or open a malicious file.

The specific flaw exists within the parsing of SCHLIB files. The issue results from the lack of proper validation of user-supplied data, which can result in a write past the end of an allocated object. An attacker can leverage this vulnerability to execute arbitrary code in the context of the current process. Was ZDI-CAN-33213.

### References

- [ZDI-26-956](https://www.zerodayinitiative.com/advisories/ZDI-26-956/) (`x_research-advisory`)
- [vendor-provided URL](https://gitlab.com/kicad/code/kicad/-/commit/b2f51d113425cf12398eb44dd97dfc30309beccf) (`vendor-advisory`)

## Affected packages

- `kicad` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+kicad+in%3Atitle))
  - 10.0.8@master
  - 10.0.4@release-26.05
- `kicad-small` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+kicad-small+in%3Atitle))
  - 10.0.8@master
  - 10.0.4@release-26.05
- `kicad-testing` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+kicad-testing+in%3Atitle))
  - 10.0-2026-11-02@master
  - 10.0-2026-05-12@release-26.05
- `kicad-unstable` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+kicad-unstable+in%3Atitle))
  - 4e769b0965@master
  - 76f8839fd2@release-26.05
- `kicad-testing-small` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+kicad-testing-small+in%3Atitle))
  - 10.0-2026-11-02@master
  - 10.0-2026-05-12@release-26.05
- `kicad-unstable-small` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+kicad-unstable-small+in%3Atitle))
  - 4e769b0965@master
  - 76f8839fd2@release-26.05
- `python313Packages.kicad` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.kicad+in%3Atitle))
  - 10.0.8@master
  - 10.0.4@release-26.05
- `python314Packages.kicad` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.kicad+in%3Atitle))
  - 10.0.8@master
  - 10.0.4@release-26.05

## Affected package maintainers

@korken89, @ryand56

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/590361
