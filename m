From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Argo Workflows 3.0.0 through 3.7.18, before 4.0.12 and 4.1.4 Path Traversal via Artifact Drivers
Date: Fri, 27 Nov 2026 13:51:41 +0000
Message-ID: <594118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/594118
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3655)

## [CVE-2026-137566](https://tracker.security.nixos.org/suggestions/by-id/79901) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-137566))

**8.7 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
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

**Argo Workflows 3.0.0 through 3.7.18, before 4.0.12 and 4.1.4 Path Traversal via Artifact Drivers**
Argo Workflows 3.0.0 through 3.7.18, 4.0.0 before 4.0.12, and 4.1.0 before 4.1.4 contains a path traversal vulnerability in the S3, GCS, and Azure Blob artifact drivers. Attackers who can write bucket objects or supply malicious artifact sources can use object keys containing ../ sequences to write arbitrary files in the executor pod, achieving code execution.

### References

- [GitHub Security Advisory (GHSA-vm9v-p987-xm32)](https://github.com/argoproj/argo-workflows/security/advisories/GHSA-vm9v-p987-xm32) (`vendor-advisory`)
- https://github.com/argoproj/argo-workflows/commit/b5b4d665e9be9b87c115f943584c3e0ae96fe073 (`patch`)
- https://github.com/argoproj/argo-workflows/commit/d087979dfac1f6b1f8a57b44c2ccd6bd55f1d696 (`patch`)
- [argo-workflows v4.1.4 Release Notes](https://github.com/argoproj/argo-workflows/releases/tag/v4.1.4) (`release-notes`)
- [argo-workflows v4.0.12 Release Notes](https://github.com/argoproj/argo-workflows/releases/tag/v4.0.12) (`release-notes`)
- https://github.com/argoproj/argo-workflows/blob/v4.1.3/workflow/artifacts/s3/s3.go#L800-L802 (`technical-description`)
- [VulnCheck Advisory: Argo Workflows 3.0.0 through 3.7.18, before 4.0.12 and 4.1.4 Path Traversal via Artifact Drivers](https://www.vulncheck.com/advisories/argo-workflows-3.0.0-through-3.7.18-before-4.0.12-and-4.1.4-path-traversal-via-artifact-drivers) (`third-party-advisory`)

## Affected packages

- `argo-workflows` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+argo-workflows+in%3Atitle))
  - 4.1.6@master
  - 3.6.10@release-26.05
  - 4.0.5@release-26.11

## Affected package maintainers

@groodt, @Joibel

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/594118
