From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: n8n-io n8n Webhook workflow-publication-applier.ts publish toctou
Date: Tue, 08 Dec 2026 14:13:08 +0000
Message-ID: <599320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599320
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3840)

## [CVE-2026-142025](https://tracker.security.nixos.org/suggestions/by-id/83900) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-142025))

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

**n8n-io n8n Webhook workflow-publication-applier.ts publish toctou**
A flaw has been found in n8n-io n8n up to 2.50.5. Impacted is the function publish of the file packages/cli/src/workflows/publication/workflow-publication-applier.ts of the component Webhook. Executing a manipulation can lead to time-of-check time-of-use. The attack may be launched remotely. The exploit has been published and may be used. The vendor was contacted early about this disclosure but did not respond in any way.

### References

- [VDB-447695 | n8n-io n8n Webhook workflow-publication-applier.ts publish toctou](https://vuldb.com/vuln/447695) (`vdb-entry`, `technical-description`)
- [Submit #1075029 | n8n-io n8n >= 2.28.0 <= 2.46.6 Race Condition](https://vuldb.com/submit/1075029) (`third-party-advisory`)
- [VDB-447695 | CTI Indicators (IOB, IOC, IOA)](https://vuldb.com/vuln/447695/cti) (`permissions-required`, `signature`)
- [CVE-2026-142025 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-142025) (`third-party-advisory`)
- https://drive.google.com/drive/folders/1Ix0jngGZjAlua_V6oV8S0lFFS_J6XY4J?usp=sharing (`exploit`)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/599320
