From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: siyuan: security issues < 3.8.11
Date: Wed, 02 Dec 2026 14:13:43 +0000
Message-ID: <596621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596621
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3764)

## [CVE-2026-140381](https://tracker.security.nixos.org/suggestions/by-id/82603) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-140381))

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:L/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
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
- Exploit Maturity (E): Not Defined (X)

**SiYuan before 3.8.11 Information Disclosure via getGlobalBacklinkContexts**
SiYuan before 3.8.11 contains an information disclosure vulnerability that allows authenticated publish Readers to retrieve metadata of publish-disabled Attribute View rows via global backlink contexts. Attackers can submit a public definition, snapshot, and carrier ID to /api/ref/getGlobalBacklinkContexts to learn hidden row titles and item, key, and value identifiers.

### References

- [GitHub Security Advisory (GHSA-jwj8-3ww9-3wm5)](https://github.com/siyuan-note/siyuan/security/advisories/GHSA-jwj8-3ww9-3wm5) (`vendor-advisory`)
- [Patch Commit](https://github.com/siyuan-note/siyuan/commit/b3706cba222b3ca9cb61a878f029c2612f75ca58) (`patch`)
- [VulnCheck Advisory: SiYuan before 3.8.11 Information Disclosure via getGlobalBacklinkContexts](https://www.vulncheck.com/advisories/siyuan-before-3.8.11-information-disclosure-via-getglobalbacklinkcontexts) (`third-party-advisory`)

## [CVE-2026-140382](https://tracker.security.nixos.org/suggestions/by-id/82987) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-140382))

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:L/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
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
- Exploit Maturity (E): Not Defined (X)

**SiYuan before 3.8.11 Missing Authorization in getNotebookConf Publish-Password Check**
SiYuan before 3.8.11 contains a missing authorization vulnerability in getNotebookConf that allows authenticated publish Readers to bypass notebook publish-password checks. Attackers knowing a visible password-gated notebook ID can POST to /api/notebook/getNotebookConf without the publish-auth cookie to obtain save destination, path, and template settings.

### References

- [GitHub Security Advisory (GHSA-9x5w-qpj8-q39w)](https://github.com/siyuan-note/siyuan/security/advisories/GHSA-9x5w-qpj8-q39w) (`vendor-advisory`, `exploit`)
- [VulnCheck Advisory: SiYuan before 3.8.11 Missing Authorization in getNotebookConf Publish-Password Check](https://www.vulncheck.com/advisories/siyuan-before-3.8.11-missing-authorization-in-getnotebookconf-publish-password-check) (`third-party-advisory`)

## [CVE-2026-140380](https://tracker.security.nixos.org/suggestions/by-id/82835) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-140380))

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:L/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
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
- Exploit Maturity (E): Not Defined (X)

**SiYuan before 3.8.11 Information Disclosure via getBackmentionDoc Keywords**
SiYuan before 3.8.11 contains an information disclosure vulnerability that allows authenticated publish Reader users to retrieve anchor phrases from password-gated notes via the /api/ref/getBackmentionDoc endpoint. Attackers can supply a known public defID and accessible refTreeID to obtain private anchor text in data.keywords without knowing the note password.

### References

- [GitHub Security Advisory (GHSA-3chm-qrqv-98f4)](https://github.com/siyuan-note/siyuan/security/advisories/GHSA-3chm-qrqv-98f4) (`vendor-advisory`, `exploit`)
- [VulnCheck Advisory: SiYuan before 3.8.11 Information Disclosure via getBackmentionDoc Keywords](https://www.vulncheck.com/advisories/siyuan-before-3.8.11-information-disclosure-via-getbackmentiondoc-keywords) (`third-party-advisory`)

## Affected packages

- `siyuan` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+siyuan+in%3Atitle))
  - 3.8.2@master
  - 3.7.3@release-26.05
  - 3.8.2@release-26.11

## Affected package maintainers

@mtul0729, @TomaSajt, @L-Trump

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/596621
