From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Lawouach ws4py Wss Client __init__.py WebSocketBaseClient.connect certificate validation
Date: Fri, 27 Nov 2026 13:55:28 +0000
Message-ID: <594134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/594134
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3671)

## [CVE-2026-136695](https://tracker.security.nixos.org/suggestions/by-id/79201) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-136695))

**2.9 LOW** | CVSS:4.0/AV:N/AC:H/AT:N/PR:N/UI:N/VC:N/VI:L/VA:N/SC:N/SI:N/SA:N/E:P
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Exploit Maturity (E): POC (P)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
- Modified Vulnerable System Impact Availability (MVA): None (N)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
- Modified Subsequent System Impact Integrity (MSI): Negligible (N)
- Modified Subsequent System Impact Availability (MSA): Negligible (N)
- Safety (S): Not Defined (X)
- Automatable (AU): Not Defined (X)
- Recovery (R): Not Defined (X)
- Value Density (V): Not Defined (X)
- Vulnerability Response Effort (RE): Not Defined (X)
- Provider Urgency (U): Not Defined (X)
- Confidentiality Req. (CR): Not Defined (X)
- Integrity Req. (IR): Not Defined (X)
- Availability Req. (AR): Not Defined (X)

**Lawouach ws4py Wss Client __init__.py WebSocketBaseClient.connect certificate validation**
A security vulnerability has been detected in Lawouach ws4py up to 0.6.0. Affected is the function WebSocketBaseClient.connect of the file ws4py/client/__init__.py of the component Wss Client. The manipulation leads to improper certificate validation. The attack can be initiated remotely. The attack is considered to have high complexity. The exploitability is told to be difficult. The exploit has been disclosed publicly and may be used.

### References

- [VDB-443652 | Lawouach ws4py Wss Client __init__.py WebSocketBaseClient.connect certificate validation](https://vuldb.com/vuln/443652) (`vdb-entry`, `technical-description`)
- [VDB-443652 | CTI Indicators (IOB, IOC, TTP, IOA)](https://vuldb.com/vuln/443652/cti) (`signature`, `permissions-required`)
- [CVE-2026-136695 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-136695) (`third-party-advisory`)
- [Submit #1058802 | 拉瓦赫 Python的WebSocket（ws4py） 0.6.0 数据真实性验证不足](https://vuldb.com/submit/1058802) (`third-party-advisory`)
- https://github.com/Lawouach/WebSocket-for-Python/issues/308 (`issue-tracking`, `exploit`)

## Affected packages

- `python313Packages.ws4py` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.ws4py+in%3Atitle))
  - 0.6.0@master
  - 0.6.0@release-26.05
  - 0.6.0@release-26.11
- `python314Packages.ws4py` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.ws4py+in%3Atitle))
  - 0.6.0@master
  - 0.6.0@release-26.05
  - 0.6.0@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/594134
