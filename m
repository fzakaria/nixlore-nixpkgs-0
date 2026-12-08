From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pangolin before 1.27.2 Unauthenticated Resource Enumeration via getResourceAuthInfo
Date: Tue, 08 Dec 2026 14:10:28 +0000
Message-ID: <599309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599309
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3830)

## [CVE-2026-142100](https://tracker.security.nixos.org/suggestions/by-id/83775) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-142100))

**6.9 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:L/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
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
- Modified Privileges Required (MPR): None (N)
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

**Pangolin before 1.27.2 Unauthenticated Resource Enumeration via getResourceAuthInfo**
Pangolin before 1.27.2 contains an information disclosure vulnerability that allows unauthenticated attackers to enumerate resources across organizations via the getResourceAuthInfo endpoint lacking organization scoping. Attackers can iterate sequential resource IDs to obtain names, domains, enabled authentication methods, and identity providers, mapping protected applications to target the weakest ones.

### References

- [pangolin 1.27.2 Release Notes](https://github.com/fosrl/pangolin/releases/tag/1.27.2) (`release-notes`)
- [GitHub Security Advisory (GHSA-xwxw-2638-jcpp)](https://github.com/fosrl/pangolin/security/advisories/GHSA-xwxw-2638-jcpp) (`vendor-advisory`)
- https://github.com/fosrl/pangolin/commit/bbf3c0e48fa4ddb6a7ded9ddb784e8ba6f07205a (`patch`)
- https://github.com/fosrl/pangolin/blob/1.27.1/server/routers/resource/getResourceAuthInfo.ts#L70-L180 (`technical-description`)
- [VulnCheck Advisory: Pangolin before 1.27.2 Unauthenticated Resource Enumeration via getResourceAuthInfo](https://www.vulncheck.com/advisories/pangolin-before-1.27.2-unauthenticated-resource-enumeration-via-getresourceauthinfo) (`third-party-advisory`)

## Affected packages

- `fosrl-pangolin` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+fosrl-pangolin+in%3Atitle))
  - 1.27.1@master
  - 1.27.1@release-26.05
  - 1.27.1@release-26.11

## Affected package maintainers

@water-sucks, @jackrosenberg

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599309
