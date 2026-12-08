From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Regclient through 0.11.7 SSRF via BlobHead Descriptor URLs
Date: Tue, 08 Dec 2026 14:01:08 +0000
Message-ID: <599275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599275
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3800)

## [CVE-2026-142208](https://tracker.security.nixos.org/suggestions/by-id/83223) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-142208))

**4.8 MEDIUM** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:P/VC:L/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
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
- Modified Attack Vector (MAV): Local (L)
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
- Exploit Maturity (E): Not Defined (X)

**Regclient through 0.11.7 SSRF via BlobHead Descriptor URLs**
Regclient through 0.11.7 contains a server-side request forgery vulnerability in Reg.BlobHead that allows attackers to trigger HEAD requests to loopback or internal hosts via attacker-chosen blob descriptor URLs. Attackers can supply crafted OCI or Docker image tars processed by regctl image import to probe internal services by observing response status or errors.

### References

- https://github.com/regclient/regclient/blob/v0.11.7/image.go#L1362-L1368 (`technical-description`)
- https://github.com/regclient/regclient/blob/v0.11.7/scheme/reg/blob.go#L86-L90 (`technical-description`)
- https://github.com/regclient/regclient/blob/v0.11.7/scheme/reg/blob.go#L122-L150 (`technical-description`)
- [VulnCheck Advisory: Regclient through 0.11.7 SSRF via BlobHead Descriptor URLs](https://www.vulncheck.com/advisories/regclient-through-0.11.7-ssrf-via-blobhead-descriptor-urls) (`third-party-advisory`)

## Affected packages

- `regbot` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+regbot+in%3Atitle))
  - 0.12.0@master
  - 0.11.5@release-26.05
  - 0.11.7@release-26.11
- `regctl` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+regctl+in%3Atitle))
  - 0.12.0@master
  - 0.11.5@release-26.05
  - 0.11.7@release-26.11
- `regsync` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+regsync+in%3Atitle))
  - 0.12.0@master
  - 0.11.5@release-26.05
  - 0.11.7@release-26.11
- `regclient` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+regclient+in%3Atitle))
  - 0.12.0@master
  - 0.11.5@release-26.05
  - 0.11.7@release-26.11

## Affected package maintainers

@maxbrunet

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599275
