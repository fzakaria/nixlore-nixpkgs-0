From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: siyuan: security issues < 3.9.0-alpha.14
Date: Tue, 08 Dec 2026 16:02:13 +0000
Message-ID: <599438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599438
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3908)

## [CVE-2026-145567](https://tracker.security.nixos.org/suggestions/by-id/85971) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-145567))

**6.8 MEDIUM** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:P/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): High (H)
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

**SiYuan before 3.9.0-alpha.14 Denial of Service via Unbounded Configuration Package Import**
SiYuan before 3.9.0-alpha.14 contains a denial of service vulnerability that allows attackers to exhaust disk and memory by supplying oversized or highly compressed import packages. Attackers can trick an administrator into importing a crafted zip through importConf or sync-provider import handlers, which unzip without size limits and crash the kernel.

### References

- [siyuan v3.9.0-alpha.14 Release Notes](https://github.com/siyuan-note/siyuan/releases/tag/v3.9.0-alpha.14) (`release-notes`)
- [GitHub Security Advisory (GHSA-6wj7-4fg6-pr68)](https://github.com/siyuan-note/siyuan/security/advisories/GHSA-6wj7-4fg6-pr68) (`vendor-advisory`)
- https://github.com/siyuan-note/siyuan/commit/299c7672eceeb1926e639c89715085912ae9900c (`patch`)
- https://github.com/siyuan-note/siyuan/blob/v3.9.0-alpha.13/kernel/api/system.go#L624-L700 (`technical-description`)
- [VulnCheck Advisory: SiYuan before 3.9.0-alpha.14 Denial of Service via Unbounded Configuration Package Import](https://www.vulncheck.com/advisories/siyuan-before-3.9.0-alpha.14-denial-of-service-via-unbounded-configuration-package-import) (`third-party-advisory`)

## [CVE-2026-145565](https://tracker.security.nixos.org/suggestions/by-id/86035) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-145565))

**7.1 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:P/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): High (H)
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

**SiYuan before 3.9.0-alpha.14 Denial of Service via Base64 Image Decompression Bomb**
SiYuan before 3.9.0-alpha.14 contains a denial of service vulnerability in processBase64Img() that decodes base64 images without enforcing pixel limits. Attackers can supply small PNGs declaring huge dimensions via clipped, pasted, or imported HTML to exhaust kernel memory and crash the SiYuan kernel.

### References

- [siyuan v3.9.0-alpha.14 Release Notes](https://github.com/siyuan-note/siyuan/releases/tag/v3.9.0-alpha.14) (`release-notes`)
- [GitHub Security Advisory (GHSA-w4r8-r82r-498j)](https://github.com/siyuan-note/siyuan/security/advisories/GHSA-w4r8-r82r-498j) (`vendor-advisory`)
- https://github.com/siyuan-note/siyuan/commit/299c7672eceeb1926e639c89715085912ae9900c (`patch`)
- https://github.com/siyuan-note/siyuan/blob/v3.9.0-alpha.13/kernel/model/import.go#L2115-L2165 (`technical-description`)
- [VulnCheck Advisory: SiYuan before 3.9.0-alpha.14 Denial of Service via Base64 Image Decompression Bomb](https://www.vulncheck.com/advisories/siyuan-before-3.9.0-alpha.14-denial-of-service-via-base64-image-decompression-bomb) (`third-party-advisory`)

## [CVE-2026-145566](https://tracker.security.nixos.org/suggestions/by-id/86086) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-145566))

**6.8 MEDIUM** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:P/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): High (H)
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

**SiYuan before 3.9.0-alpha.14 Denial of Service via Zip Bomb in Archive Unzip**
SiYuan before 3.9.0-alpha.14 contains a denial of service vulnerability that allows attackers to exhaust disk space by supplying a zip bomb extracted through /api/archive/unzip or the MCP unzip tool. Attackers can place a small, highly compressed ZIP in the victim's workspace that, when extracted by the victim or an AI agent, writes gigabytes of data and makes the workspace unavailable.

### References

- [siyuan v3.9.0-alpha.14 Release Notes](https://github.com/siyuan-note/siyuan/releases/tag/v3.9.0-alpha.14) (`release-notes`)
- [GitHub Security Advisory (GHSA-8q96-3944-pwp2)](https://github.com/siyuan-note/siyuan/security/advisories/GHSA-8q96-3944-pwp2) (`vendor-advisory`)
- https://github.com/siyuan-note/siyuan/commit/299c7672eceeb1926e639c89715085912ae9900c (`patch`)
- https://github.com/siyuan-note/siyuan/blob/v3.9.0-alpha.13/kernel/util/zip_entry.go#L16-L41 (`technical-description`)
- [VulnCheck Advisory: SiYuan before 3.9.0-alpha.14 Denial of Service via Zip Bomb in Archive Unzip](https://www.vulncheck.com/advisories/siyuan-before-3.9.0-alpha.14-denial-of-service-via-zip-bomb-in-archive-unzip) (`third-party-advisory`)

## [CVE-2026-145556](https://tracker.security.nixos.org/suggestions/by-id/85955) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-145556))

**8.6 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:P/VC:H/VI:H/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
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

**SiYuan before 3.9.0-alpha.14 Stored XSS via Web Clipper Metadata in Inbox**
SiYuan before 3.9.0-alpha.14 contains a stored cross-site scripting vulnerability in the Inbox dock that allows attackers to inject script through unsanitized shorthandTitle, shorthandURL and shorthandDesc fields of clipped entries. Attackers controlling a web page title or URL can execute JavaScript in the SiYuan renderer when victims clip and open the entry, then use the kernel API to read and modify notes and files.

### References

- [siyuan v3.9.0-alpha.14 Release Notes](https://github.com/siyuan-note/siyuan/releases/tag/v3.9.0-alpha.14) (`release-notes`)
- [GitHub Security Advisory (GHSA-43f7-xj5x-mc34)](https://github.com/siyuan-note/siyuan/security/advisories/GHSA-43f7-xj5x-mc34) (`vendor-advisory`)
- https://github.com/siyuan-note/siyuan/commit/299c7672eceeb1926e639c89715085912ae9900c (`patch`)
- https://github.com/siyuan-note/siyuan/blob/v3.8.12/app/src/layout/dock/Inbox.ts#L210-L252 (`technical-description`)
- https://github.com/siyuan-note/siyuan/blob/v3.8.12/app/src/util/hostCapabilities.ts#L103-L108 (`technical-description`)
- [VulnCheck Advisory: SiYuan before 3.9.0-alpha.14 Stored XSS via Web Clipper Metadata in Inbox](https://www.vulncheck.com/advisories/siyuan-before-3.9.0-alpha.14-stored-xss-via-web-clipper-metadata-in-inbox) (`third-party-advisory`)

## Affected packages

- `siyuan` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+siyuan+in%3Atitle))
  - 3.8.2@master
  - 3.7.3@release-26.05
  - 3.8.2@release-26.11

## Affected package maintainers

@L-Trump, @mtul0729, @TomaSajt

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599438
