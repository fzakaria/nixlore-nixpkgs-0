From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Aider-AI Aider AWS EC2 Metadata Endpoint api_docs.py requests.get server-side request forgery
Date: Mon, 01 Jun 2026 09:38:33 +0000
Message-ID: <526682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526682
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-10177](https://nvd.nist.gov/vuln/detail/CVE-2026-10177)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1810)
- affected package maintainers: cc @yzx9, @happysalada

## Description

A security vulnerability has been detected in Aider-AI Aider 0.86.3. This affects the function requests.get of the file api_docs.py of the component AWS EC2 Metadata Endpoint. The manipulation leads to server-side request forgery. The attack is possible to be carried out remotely. The exploit has been disclosed publicly and may be used. It is suggested to install a patch to address this issue. The pull request to fix this issue awaits acceptance.

## References

- [VDB-367458 | Aider-AI Aider AWS EC2 Metadata Endpoint api_docs.py requests.get server-side request forgery](https://vuldb.com/vuln/367458) (`vdb-entry`, `technical-description`)
- [VDB-367458 | CTI Indicators (IOB, IOC, IOA)](https://vuldb.com/vuln/367458/cti) (`signature`, `permissions-required`)
- [CVE-2026-10177 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-10177) (`third-party-advisory`)
- [Submit #819911 | paul-gauthier Aider 0.86.3 Server-Side Request Forgery](https://vuldb.com/submit/819911) (`third-party-advisory`)
- https://github.com/Aider-AI/aider/issues/5075 (`issue-tracking`, `exploit`)
- https://github.com/Aider-AI/aider/pull/5137 (`patch`, `issue-tracking`)
- https://github.com/Aider-AI/aider/ (`product`)

**2.1 LOW** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:L/VI:L/VA:L/SC:N/SI:N/SA:N/E:P
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Exploit Maturity (E): POC (P)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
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

Affected packages
- `aider-chat` (0.86.1@nixos-25.11, 0.86.1@nixos-unstable)
- `aider-chat-full` (0.86.1@nixos-25.11, 0.86.1@nixos-unstable)
- `pkgsRocm.aider-chat` (0.86.1@nixos-unstable)
- `aider-chat-with-help` (0.86.1@nixos-25.11, 0.86.1@nixos-unstable)
- `aider-chat-with-bedrock` (0.86.1@nixos-25.11, 0.86.1@nixos-unstable)
- `aider-chat-with-browser` (0.86.1@nixos-25.11, 0.86.1@nixos-unstable)
- `pkgsRocm.aider-chat-full` (0.86.1@nixos-25.11, 0.86.1@nixos-unstable)
- `aider-chat-with-playwright` (0.86.1@nixos-25.11, 0.86.1@nixos-unstable)
- `pkgsRocm.aider-chat-with-help` (0.86.1@nixos-25.11, 0.86.1@nixos-unstable)
- `pkgsRocm.aider-chat-with-bedrock` (0.86.1@nixos-unstable)
- `pkgsRocm.aider-chat-with-browser` (0.86.1@nixos-unstable)
- `pkgsRocm.aider-chat-with-playwright` (0.86.1@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/526682
