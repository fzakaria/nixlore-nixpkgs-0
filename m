From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Aider-AI Aider Shell Command Confirmation io.py confirm_ask protection mechanism
Date: Tue, 01 Dec 2026 20:53:49 +0000
Message-ID: <596269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596269
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3751)

## [CVE-2026-138386](https://tracker.security.nixos.org/suggestions/by-id/81466) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-138386))

**0.9 LOW** | CVSS:4.0/AV:L/AC:L/AT:N/PR:L/UI:P/VC:L/VI:L/VA:L/SC:N/SI:N/SA:N/E:P
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Exploit Maturity (E): POC (P)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
- Modified Vulnerable System Impact Availability (MVA): Low (L)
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

**Aider-AI Aider Shell Command Confirmation io.py confirm_ask protection mechanism**
A security flaw has been discovered in Aider-AI Aider up to 0.86.2. The impacted element is the function confirm_ask of the file aider/io.py of the component Shell Command Confirmation Handler. The manipulation results in protection mechanism failure. The attack needs to be approached locally. The exploit has been released to the public and may be used for attacks. The pull request to fix this issue awaits acceptance.

### References

- [VDB-445189 | Aider-AI Aider Shell Command Confirmation io.py confirm_ask protection mechanism](https://vuldb.com/vuln/445189) (`technical-description`, `vdb-entry`)
- [Submit #1077442 | Aider-AI Aider 0.86.2 Protection Mechanism Failure](https://vuldb.com/submit/1077442) (`third-party-advisory`)
- [VDB-445189 | CTI Indicators (IOB, IOC, IOA)](https://vuldb.com/vuln/445189/cti) (`permissions-required`, `signature`)
- https://github.com/Aider-AI/aider/ (`product`)
- [CVE-2026-138386 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-138386) (`third-party-advisory`)
- https://github.com/Aider-AI/aider/pull/5957 (`issue-tracking`, `patch`)
- https://github.com/Aider-AI/aider/issues/5955 (`issue-tracking`, `exploit`)

## Affected packages

- `aider-chat` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+aider-chat+in%3Atitle))
  - 0.86.1@master
  - 0.86.1@release-26.05
  - 0.86.1@release-26.11
- `pkgsRocm.aider-chat` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.aider-chat+in%3Atitle))
  - 0.86.1@release-26.05

## Affected package maintainers

@yzx9, @happysalada

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/596269
