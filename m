From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: usememos OAuth2 Identity Provider SSO IdentityProviderButtons.tsx handleSignInWithIdentityProvider cross site scripting
Date: Tue, 08 Dec 2026 14:04:07 +0000
Message-ID: <599285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599285
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3809)

## [CVE-2026-142014](https://tracker.security.nixos.org/suggestions/by-id/83345) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-142014))

**1.9 LOW** | CVSS:4.0/AV:N/AC:L/AT:N/PR:H/UI:P/VC:N/VI:L/VA:N/SC:N/SI:N/SA:N/E:P
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): High (H)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Exploit Maturity (E): POC (P)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): High (H)
- Modified User Interaction (MUI): Passive (P)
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

**usememos OAuth2 Identity Provider SSO IdentityProviderButtons.tsx handleSignInWithIdentityProvider cross site scripting**
A vulnerability was identified in usememos memos up to 0.31.0. Affected by this vulnerability is the function handleSignInWithIdentityProvider of the file web/src/components/IdentityProviderButtons.tsx of the component OAuth2 Identity Provider SSO. The manipulation of the argument authUrl leads to cross site scripting. It is possible to initiate the attack remotely. The exploit is publicly available and might be used. Upgrading to version 26.10.0 addresses this issue. The identifier of the patch is e216c28863cdbf31603349d75c904253666e0cc4. It is suggested to upgrade the affected component.

### References

- [VDB-447690 | usememos OAuth2 Identity Provider SSO IdentityProviderButtons.tsx handleSignInWithIdentityProvider cross site scripting](https://vuldb.com/vuln/447690) (`technical-description`, `vdb-entry`)
- [Submit #1074574 | usememos memos 0.31.0 Cross Site Scripting](https://vuldb.com/submit/1074574) (`third-party-advisory`)
- [VDB-447690 | CTI Indicators (IOB, IOC, TTP, IOA)](https://vuldb.com/vuln/447690/cti) (`permissions-required`, `signature`)
- https://github.com/usememos/memos/ (`product`)
- [CVE-2026-142014 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-142014) (`third-party-advisory`)
- https://github.com/usememos/memos/pull/6507 (`issue-tracking`, `patch`)
- https://github.com/usememos/memos/releases/tag/26.10.0 (`patch`)
- https://github.com/usememos/memos/commit/e216c28863cdbf31603349d75c904253666e0cc4 (`patch`)

## Affected packages

- `memos` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+memos+in%3Atitle))
  - 0.31.0@master
  - 0.25.3@release-26.05
  - 0.31.0@release-26.11

## Affected package maintainers

@kuflierl, @5aaee9

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599285
