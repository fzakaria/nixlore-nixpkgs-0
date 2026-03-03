From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: YosysHQ yosys BLIF File rtlil.h set heap-based overflow
Date: Tue, 03 Mar 2026 07:43:08 +0000
Message-ID: <496120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496120
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-3407](https://nvd.nist.gov/vuln/detail/CVE-2026-3407)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0497)
- affected package maintainers: cc @Luflosi, @VShell, @thoughtpolice

## Description

A vulnerability was determined in YosysHQ yosys up to 0.62. This affects the function Yosys::RTLIL::Const::set of the file kernel/rtlil.h of the component BLIF File Parser. This manipulation causes heap-based buffer overflow. It is possible to launch the attack on the local host. The exploit has been publicly disclosed and may be utilized. Applying a patch is the recommended action to fix this issue. It appears that the issue is not reproducible all the time.

CVSS CVSS:3.1/AV:L/AC:L/PR:L/UI:N/S:U/C:N/I:N/A:L/E:P/RL:O/RC:C
- CVSS version: 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Exploit Code Maturity (E): Proof-of-Concept (P)
- Remediation Level (RL): Official Fix (O)
- Report Confidence (RC): Confirmed (C)

Affected packages
- `yosys` (0.55@nixos-25.11, 0.62@nixos-unstable)

## Additional comment
```
Upstream issue: https://github.com/YosysHQ/yosys/issues/5677
PRs:
* https://github.com/YosysHQ/yosys/pull/5680
* https://github.com/YosysHQ/yosys/pull/5681
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/496120
