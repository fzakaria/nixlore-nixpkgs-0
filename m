From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Graylog through 7.2.3 Missing Authorization via Data Node Bulk Endpoints
Date: Tue, 08 Dec 2026 14:05:32 +0000
Message-ID: <599290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599290
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3814)

## [CVE-2026-142307](https://tracker.security.nixos.org/suggestions/by-id/83456) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-142307))

**7.1 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:N/VI:L/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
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

**Graylog through 7.2.3 Missing Authorization via Data Node Bulk Endpoints**
Graylog through 7.2.3 contains a missing authorization vulnerability that allows any authenticated user to stop, start, or remove Data Nodes via the bulk_stop, bulk_start, and bulk_remove endpoints. Low-privileged users with the Reader role can stop OpenSearch processes or remove nodes from the cluster, taking down search and indexing.

### References

- [VulnCheck Advisory: Graylog through 7.2.3 Missing Authorization via Data Node Bulk Endpoints](https://www.vulncheck.com/advisories/graylog-through-7.2.3-missing-authorization-via-data-node-bulk-endpoints) (`third-party-advisory`)
- https://github.com/Graylog2/graylog2-server/blob/7.2.3/graylog2-server/src/main/java/org/graylog2/rest/resources/datanodes/DataNodeManagementResource.java#L79-L90 (`technical-description`)
- https://github.com/Graylog2/graylog2-server/blob/7.2.3/graylog2-server/src/main/java/org/graylog2/rest/resources/datanodes/DataNodeManagementResource.java#L177-L197 (`technical-description`)

## Affected packages

- `graylog-6_0` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+graylog-6_0+in%3Atitle))
  - 6.0.14@master
  - 6.0.14@release-26.05
  - 6.0.14@release-26.11
- `graylog-6_1` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+graylog-6_1+in%3Atitle))
  - 6.1.8@master
  - 6.1.8@release-26.05
  - 6.1.8@release-26.11

## Affected package maintainers

@bbenno

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599290
