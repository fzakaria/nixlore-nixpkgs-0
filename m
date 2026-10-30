From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ultralytics torch_safe_load Command Injection Remote Code Execution Vulnerability
Date: Fri, 30 Oct 2026 08:38:49 +0000
Message-ID: <580856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580856
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3244)

## [CVE-2026-118615](https://tracker.security.nixos.org/suggestions/by-id/62606) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-118615))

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

**Ultralytics torch_safe_load Command Injection Remote Code Execution Vulnerability**
Ultralytics torch_safe_load Command Injection Remote Code Execution Vulnerability. This vulnerability allows remote attackers to execute arbitrary code on affected installations of Ultralytics. User interaction is required to exploit this vulnerability in that the target must visit a malicious page or open a malicious file.

The specific flaw exists within the torch_safe_load function. The issue results from the lack of proper validation of a user-supplied string before using it to execute a system call. An attacker can leverage this vulnerability to execute code in the context of the current user. Was ZDI-CAN-30122.

### References

- [ZDI-26-814](https://www.zerodayinitiative.com/advisories/ZDI-26-814/) (`x_research-advisory`)

## Affected packages

- `ultralytics` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+ultralytics+in%3Atitle+-%3E+in%3Atitle))
  - 8.4.51@master
  - 8.4.48@release-26.05
- `pkgsRocm.ultralytics` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.ultralytics+in%3Atitle+-%3E+in%3Atitle))
  - 8.4.51@master
  - 8.4.48@release-26.05
- `python313Packages.ultralytics` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.ultralytics+in%3Atitle+-%3E+in%3Atitle))
  - 8.4.51@master
  - 8.4.48@release-26.05
- `python314Packages.ultralytics` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.ultralytics+in%3Atitle+-%3E+in%3Atitle))
  - 8.4.51@master
  - 8.4.48@release-26.05

## Affected package maintainers

@mana-byte, @osbm

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/580856
