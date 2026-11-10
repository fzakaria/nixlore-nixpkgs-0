From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: elizaOS eliza HTTP Server api-base-owner.ts information disclosure
Date: Tue, 10 Nov 2026 14:18:41 +0000
Message-ID: <586125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/586125
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3428)

## [CVE-2026-124587](https://tracker.security.nixos.org/suggestions/by-id/68929) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-124587))

**2.1 LOW** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:P/VC:L/VI:N/VA:N/SC:N/SI:N/SA:N/E:P
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Exploit Maturity (E): POC (P)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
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

**elizaOS eliza HTTP Server api-base-owner.ts information disclosure**
A vulnerability was identified in elizaOS eliza 2.0.3-beta.7. The affected element is an unknown function of the file packages/app/platforms/electrobun/src/lifecycle/api-base-owner.ts of the component HTTP Server. Such manipulation leads to information disclosure. It is possible to launch the attack remotely. The exploit is publicly available and might be used. The name of the patch is cf6fa193017e70884e01c5bb7890f74b6b2b79d2. A patch should be applied to remediate this issue.

### References

- [VDB-433011 | elizaOS eliza HTTP Server api-base-owner.ts information disclosure](https://vuldb.com/vuln/433011) (`vdb-entry`)
- [VDB-433011 | CTI Indicators (IOB, IOC, TTP, IOA)](https://vuldb.com/vuln/433011/cti) (`permissions-required`, `signature`)
- [CVE-2026-124587 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-124587) (`third-party-advisory`)
- [Submit #1039543 | github.com/elizaOS eliza 2.0.3-beta.7 Local Sensitive Logic exposure lead to token leak](https://vuldb.com/submit/1039543) (`third-party-advisory`)
- https://github.com/elizaOS/eliza/issues/33034 (`issue-tracking`, `exploit`)
- https://github.com/elizaOS/eliza/pull/33142 (`issue-tracking`, `patch`)
- https://github.com/elizaOS/eliza/commit/cf6fa193017e70884e01c5bb7890f74b6b2b79d2 (`patch`)
- https://github.com/elizaOS/eliza/ (`product`)

### Additional comment
```
Needs something for stable
```
## Affected packages

- `eliza` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+eliza+in%3Atitle))
  - 0-unstable-2026-10-25@master
  - 0-unstable-2026-03-28@release-26.05

## Affected package maintainers

@EmanuelM153

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/586125
