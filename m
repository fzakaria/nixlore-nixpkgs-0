From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pixelfed OAuth Scope ApiV1Controller.php instancePeers missing authentication
Date: Mon, 21 Sep 2026 12:55:21 +0000
Message-ID: <565532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/565532
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2688)

## [CVE-2026-93960](https://nvd.nist.gov/vuln/detail/CVE-2026-93960)

**2.1 LOW** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:N/VI:L/VA:N/SC:N/SI:N/SA:N/E:P
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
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
- Modified Privileges Required (MPR): Low (L)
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

**Pixelfed OAuth Scope ApiV1Controller.php instancePeers missing authentication**
A vulnerability was identified in Pixelfed up to 0.12.11. Impacted is the function instancePeers of the file app/Http/Controllers/Api/ApiV1Controller.php of the component OAuth Scope Handler. Such manipulation of the argument ID leads to missing authentication. The attack may be performed from remote. The exploit is publicly available and might be used. Upgrading to version 0.12.10 is recommended to address this issue. The name of the patch is 68dca5097305fa0065d029587b2233524636025a. Upgrading the affected component is advised.

### References

- [VDB-407919 | Pixelfed OAuth Scope ApiV1Controller.php instancePeers missing authentication](https://vuldb.com/vuln/407919) (`technical-description`, `vdb-entry`)
- [VDB-407919 | CTI Indicators (IOB, IOC, IOA)](https://vuldb.com/vuln/407919/cti) (`permissions-required`, `signature`)
- [CVE-2026-93960 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-93960) (`third-party-advisory`)
- [Submit #944207 | pixelfed commit f0ac4aa Missing Authentication](https://vuldb.com/submit/944207) (`third-party-advisory`)
- https://github.com/pixelfed/pixelfed/issues/6643 (`exploit`, `issue-tracking`)
- https://github.com/pixelfed/pixelfed/pull/6774 (`patch`, `issue-tracking`)
- https://github.com/pixelfed/pixelfed/commit/68dca5097305fa0065d029587b2233524636025a (`patch`)
- https://github.com/pixelfed/pixelfed/releases/tag/v0.12.10 (`patch`)
- https://github.com/pixelfed/pixelfed/ (`product`)

### Affected packages

- `pixelfed` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pixelfed+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @Prince213, @phanirithvij, @ethancedwards8, @eljamm

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/565532
