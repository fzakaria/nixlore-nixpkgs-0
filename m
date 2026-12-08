From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pixelfed through 0.15.2 Remote Profile Deletion via DeleteWorker Signature Check
Date: Tue, 08 Dec 2026 14:20:09 +0000
Message-ID: <599352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599352
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3865)

## [CVE-2026-144668](https://tracker.security.nixos.org/suggestions/by-id/85360) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144668))

**6.3 MEDIUM** | CVSS:4.0/AV:N/AC:H/AT:P/PR:N/UI:N/VC:N/VI:L/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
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
- Exploit Maturity (E): Not Defined (X)

**Pixelfed through 0.15.2 Remote Profile Deletion via DeleteWorker Signature Check**
Pixelfed through 0.15.2 contains an improper authentication vulnerability in DeleteWorker::verifySignature that allows remote attackers to delete other same-host remote profiles by failing to bind the signer to the activity actor. Attackers with an account on a multi-user remote instance can sign a Delete activity naming another account on that instance, removing the victim's cached profile and locally stored federated data.

### References

- https://github.com/pixelfed/pixelfed/commit/a782bba6363838a04883de8685499576ad8ba3ce (`patch`)
- https://github.com/pixelfed/pixelfed/blob/v0.15.2/app/Jobs/InboxPipeline/DeleteWorker.php#L85-L106 (`technical-description`)
- https://github.com/pixelfed/pixelfed/blob/v0.15.2/app/Jobs/InboxPipeline/DeleteWorker.php#L175-L200 (`technical-description`)
- [VulnCheck Advisory: Pixelfed through 0.15.2 Remote Profile Deletion via DeleteWorker Signature Check](https://www.vulncheck.com/advisories/pixelfed-through-0.15.2-remote-profile-deletion-via-deleteworker-signature-check) (`third-party-advisory`)

## Affected packages

- `pixelfed` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pixelfed+in%3Atitle))
  - 0.15.2@master
  - 0.15.2@release-26.05
  - 0.15.2@release-26.11

## Affected package maintainers

@phanirithvij, @eljamm, @Prince213, @ethancedwards8

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599352
