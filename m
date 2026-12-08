From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Molunerfinn PicGo Remote Notice index.ts RemoteNoticeHandler.doActions redirect
Date: Tue, 08 Dec 2026 13:56:02 +0000
Message-ID: <599262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599262
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3788)

## [CVE-2026-145888](https://tracker.security.nixos.org/suggestions/by-id/86735) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-145888))

**2.1 LOW** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:P/VC:N/VI:L/VA:N/SC:N/SI:N/SA:N/E:P
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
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
- Modified Privileges Required (MPR): None (N)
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

**Molunerfinn PicGo Remote Notice index.ts RemoteNoticeHandler.doActions redirect**
A vulnerability was determined in Molunerfinn PicGo up to 3.0.3. This impacts the function RemoteNoticeHandler.doActions of the file src/main/apis/app/remoteNotice/index.ts of the component Remote Notice Handler. Executing a manipulation can lead to open redirect. It is possible to launch the attack remotely. The exploit has been publicly disclosed and may be utilized. Upgrading to version 3.0.4 will fix this issue. This patch is called 01f86c175969f7a0a2cfbdcf3ad0634c47d009f0. Upgrading the affected component is recommended.

### References

- [VDB-450911 | Molunerfinn PicGo Remote Notice index.ts RemoteNoticeHandler.doActions redirect](https://vuldb.com/vuln/450911) (`vdb-entry`, `technical-description`)
- [Submit #1095349 | https://github.com/Molunerfinn/ PicGo commit 78283f490874eed70f99f0639104a68416bbc175 Improper Authorization in Handler for Custom URL Scheme](https://vuldb.com/submit/1095349) (`third-party-advisory`)
- [VDB-450911 | CTI Indicators (IOB, IOC, TTP, IOA)](https://vuldb.com/vuln/450911/cti) (`permissions-required`, `signature`)
- https://github.com/Molunerfinn/PicGo/ (`product`)
- [CVE-2026-145888 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-145888) (`third-party-advisory`)
- https://github.com/Molunerfinn/PicGo/pull/1459 (`patch`, `issue-tracking`)
- https://github.com/Molunerfinn/PicGo/issues/1458 (`exploit`, `issue-tracking`)
- https://github.com/Molunerfinn/PicGo/releases/tag/v3.0.4 (`patch`)
- https://github.com/Molunerfinn/PicGo/commit/01f86c175969f7a0a2cfbdcf3ad0634c47d009f0 (`patch`)

## Affected packages

- `picgo` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+picgo+in%3Atitle))
  - 3.0.3@master
  - 3.0.2@release-26.05
  - 3.0.3@release-26.11

## Affected package maintainers

@qrzbing

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599262
