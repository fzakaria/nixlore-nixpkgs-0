From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: n8n-io n8n Agent agent-chat-hitl-resume-handler.ts handleAction authorization
Date: Tue, 08 Dec 2026 14:13:04 +0000
Message-ID: <599319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599319
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3839)

## [CVE-2026-142024](https://tracker.security.nixos.org/suggestions/by-id/83725) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-142024))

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

**n8n-io n8n Agent agent-chat-hitl-resume-handler.ts handleAction authorization**
A vulnerability was detected in n8n-io n8n up to 2.50.5. This issue affects the function handleAction of the file packages/cli/src/modules/agents/integrations/agent-chat-hitl-resume-handler.ts of the component Agent Handler. Performing a manipulation results in missing authorization. The attack may be initiated remotely. The exploit is now public and may be used. The vendor was contacted early about this disclosure but did not respond in any way.

### References

- [VDB-447694 | n8n-io n8n Agent agent-chat-hitl-resume-handler.ts handleAction authorization](https://vuldb.com/vuln/447694) (`vdb-entry`, `technical-description`)
- [Submit #1074954 | n8n-io n8n <=2.46.6 Improper Authorization](https://vuldb.com/submit/1074954) (`third-party-advisory`)
- [VDB-447694 | CTI Indicators (IOB, IOC, IOA)](https://vuldb.com/vuln/447694/cti) (`permissions-required`, `signature`)
- [CVE-2026-142024 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-142024) (`third-party-advisory`)

## Affected packages

- `n8n` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+n8n+in%3Atitle))
  - 2.39.6@master
  - 2.39.6@release-26.05
  - 2.39.6@release-26.11

## Affected package maintainers

@AdrienLemaire, @sweenu, @wrbbz, @gepbird

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599319
