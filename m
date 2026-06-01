From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Aider-AI Aider Code Generation Workflow sql injection
Date: Mon, 01 Jun 2026 09:38:31 +0000
Message-ID: <526681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526681
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-10176](https://nvd.nist.gov/vuln/detail/CVE-2026-10176)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1809)
- affected package maintainers: cc @yzx9, @happysalada

## Description

A weakness has been identified in Aider-AI Aider 0.86.3. Affected by this issue is some unknown functionality of the component Code Generation Workflow. Executing a manipulation can lead to sql injection. The attack can be executed remotely. The exploit has been made available to the public and could be used for attacks. The project was informed of the problem early through an issue report but has not responded yet.

## References

- [VDB-367457 | Aider-AI Aider Code Generation Workflow sql injection](https://vuldb.com/vuln/367457) (`vdb-entry`)
- [Submit #819910 | paul-gauthier Aider 0.86.3 Code Injection](https://vuldb.com/submit/819910) (`third-party-advisory`)
- https://github.com/Aider-AI/aider/issues/5077 (`issue-tracking`, `exploit`)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/526681
