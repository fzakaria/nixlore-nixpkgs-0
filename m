From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: logseq Local HTTP API server.cljs validate-auth-token missing authentication
Date: Tue, 10 Nov 2026 14:18:44 +0000
Message-ID: <586126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/586126
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3429)

## [CVE-2026-124573](https://tracker.security.nixos.org/suggestions/by-id/68933) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-124573))

**5.5 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:L/VI:L/VA:L/SC:N/SI:N/SA:N/E:P
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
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
- Modified Privileges Required (MPR): None (N)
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

**logseq Local HTTP API server.cljs validate-auth-token missing authentication**
A vulnerability was found in logseq 2.0.1/2.0.2. This affects the function validate-auth-token of the file src/electron/electron/server.cljs of the component Local HTTP API. The manipulation results in missing authentication. The attack may be performed from remote. The exploit has been made public and could be used. The project was informed of the problem early through an issue report but has not responded yet.

### References

- [VDB-432919 | logseq Local HTTP API server.cljs validate-auth-token missing authentication](https://vuldb.com/vuln/432919) (`vdb-entry`, `technical-description`)
- [VDB-432919 | CTI Indicators (IOB, IOC, IOA)](https://vuldb.com/vuln/432919/cti) (`permissions-required`, `signature`)
- [CVE-2026-124573 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-124573) (`third-party-advisory`)
- [Submit #1035945 | https://github.com/logseq logseq 2.0.1 Local Sensitive Logic exposure lead to Command Execution](https://vuldb.com/submit/1035945) (`third-party-advisory`)
- https://github.com/logseq/logseq/issues/13596 (`issue-tracking`, `exploit`)
- https://github.com/logseq/logseq/ (`product`)

### Additional comment
```
Patch: https://github.com/logseq/logseq/commit/cdfe1147e41e7176ac4274e1c9a996268e622250
```
## Affected packages

- `logseq` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+logseq+in%3Atitle))
  - 0.10.15@master
  - 0.10.15@release-26.05

## Affected package maintainers

@TomaSajt

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/586126
