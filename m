From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ollama Pull API name.go IsValid server-side request forgery
Date: Tue, 13 Oct 2026 16:52:53 +0000
Message-ID: <573662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/573662
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2994)

## [CVE-2026-108836](https://tracker.security.nixos.org/suggestions/by-id/51427) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-108836))

**5.5 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:L/VI:L/VA:L/SC:N/SI:N/SA:N/E:P
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Exploit Maturity (E): POC (P)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
- Modified Vulnerable System Impact Availability (MVA): Low (L)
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

**Ollama Pull API name.go IsValid server-side request forgery**
A vulnerability has been found in Ollama up to 0.34.1. The affected element is the function IsValid of the file types/model/name.go of the component Pull API. The manipulation leads to server-side request forgery. It is possible to initiate the attack remotely. The exploit has been disclosed to the public and may be used. Upgrading to version 0.34.2 is sufficient to fix this issue. The identifier of the patch is dfabde4539e42ba1e1eab50a3a50b88aea7958a0. It is suggested to upgrade the affected component.

### References

- [VDB-416610 | Ollama Pull API name.go IsValid server-side request forgery](https://vuldb.com/vuln/416610) (`vdb-entry`, `technical-description`)
- [VDB-416610 | CTI Indicators (IOB, IOC, IOA)](https://vuldb.com/vuln/416610/cti) (`signature`, `permissions-required`)
- [CVE-2026-108836 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-108836) (`third-party-advisory`)
- [Submit #972855 | ollama Ollama 0.34 7PK Input Validation and Representation](https://vuldb.com/submit/972855) (`third-party-advisory`)
- https://github.com/aLtEr6/test.git (`related`)
- https://github.com/ollama/ollama/pull/18512 (`issue-tracking`, `patch`)
- https://github.com/aLtEr6/test/blob/main/test.pdf (`exploit`)
- https://github.com/ollama/ollama/commit/dfabde4539e42ba1e1eab50a3a50b88aea7958a0 (`patch`)
- https://github.com/ollama/ollama/releases/tag/v0.34.2 (`patch`)
- https://github.com/ollama/ollama/ (`product`)

### Additional comment
```
Needs something for stable
```
## Affected packages

- `ollama` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+ollama+in%3Atitle+-%3E+in%3Atitle))
  - 0.40.2@master
  - 0.11.10@release-25.05
  - 0.21.1@release-25.11
  - 0.32.3@release-26.05
- `ollama-cpu` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+ollama-cpu+in%3Atitle+-%3E+in%3Atitle))
  - 0.40.2@master
  - 0.21.1@release-25.11
  - 0.32.3@release-26.05
- `ollama-cuda` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+ollama-cuda+in%3Atitle+-%3E+in%3Atitle))
  - 0.40.2@master
  - 0.11.10@release-25.05
  - 0.21.1@release-25.11
  - 0.32.3@release-26.05
- `ollama-rocm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+ollama-rocm+in%3Atitle+-%3E+in%3Atitle))
  - 0.40.2@master
  - 0.11.10@release-25.05
  - 0.21.1@release-25.11
  - 0.32.3@release-26.05
- `ollama-vulkan` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+ollama-vulkan+in%3Atitle+-%3E+in%3Atitle))
  - 0.40.2@master
  - 0.21.1@release-25.11
  - 0.32.3@release-26.05
- `pkgsRocm.ollama` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.ollama+in%3Atitle+-%3E+in%3Atitle))
  - 0.40.2@master
  - 0.21.1@release-25.11
  - 0.32.3@release-26.05

## Affected package maintainers

@prusnak

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/573662
