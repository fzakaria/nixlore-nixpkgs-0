From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: osrg GoBGP BGP OPEN Message bgp.go DecodeFromBytes access control
Date: Tue, 31 Mar 2026 11:52:34 +0000
Message-ID: <505301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505301
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-5122](https://nvd.nist.gov/vuln/detail/CVE-2026-5122)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0860)
- affected package maintainers: cc @higebu

## Description

A security flaw has been discovered in osrg GoBGP up to 4.3.0. This affects the function DecodeFromBytes of the file pkg/packet/bgp/bgp.go of the component BGP OPEN Message Handler. Performing a manipulation of the argument domainNameLen results in improper access controls. The attack may be initiated remotely. A high degree of complexity is needed for the attack. The exploitability is reported as difficult. The patch is named 2b09db390a3d455808363c53e409afe6b1b86d2d. It is suggested to install a patch to address this issue.

**3.7 LOW** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:N/I:L/A:N/E:X/RL:O/RC:C
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Exploit Code Maturity (E): Not Defined (X)
- Remediation Level (RL): Official Fix (O)
- Report Confidence (RC): Confirmed (C)

Affected packages
- `gobgp` (3.37.0@nixos-25.11, 4.3.0@nixos-unstable)
- `gobgpd` (3.37.0@nixos-25.11, 4.3.0@nixos-unstable)

## Additional comment
```
https://github.com/osrg/gobgp/pull/3343
https://github.com/osrg/gobgp/commit/2b09db390a3d455808363c53e409afe6b1b86d2d
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/505301
