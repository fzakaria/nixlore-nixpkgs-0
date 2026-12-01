From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vllm-project vLLM Multimodal Processing inputs.py ProcessorInputs.get_mm_hashes data authenticity
Date: Tue, 01 Dec 2026 20:52:54 +0000
Message-ID: <596262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596262
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3746)

## [CVE-2026-139818](https://tracker.security.nixos.org/suggestions/by-id/81089) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-139818))

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:N/VI:L/VA:N/SC:N/SI:N/SA:N/E:X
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
- Exploit Maturity (E): Not Defined (X)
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

**vllm-project vLLM Multimodal Processing inputs.py ProcessorInputs.get_mm_hashes data authenticity**
A weakness has been identified in vllm-project vLLM up to 0.34.0. The impacted element is the function ProcessorInputs.get_mm_hashes of the file vllm/multimodal/processing/inputs.py of the component Multimodal Processing. This manipulation of the argument uuid causes insufficient verification of data authenticity. The attack can be initiated remotely. Upgrading to version 0.34.1rc0 is sufficient to resolve this issue. Patch name: dfbda4bfc667d74e831075b6dbaf3caa5d659482. The affected component should be upgraded.

### References

- [VDB-445442 | vllm-project vLLM Multimodal Processing inputs.py ProcessorInputs.get_mm_hashes data authenticity](https://vuldb.com/vuln/445442) (`technical-description`, `vdb-entry`)
- [Submit #1081833 | vLLM Project vLLM 0.27.1 and 0.31.0. Cross-Request Output Manipulation](https://vuldb.com/submit/1081833) (`third-party-advisory`)
- [VDB-445442 | CTI Indicators (IOB, IOC, IOA)](https://vuldb.com/vuln/445442/cti) (`permissions-required`, `signature`)
- https://github.com/vllm-project/vllm/ (`product`)
- [CVE-2026-139818 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-139818) (`third-party-advisory`)
- https://github.com/vllm-project/vllm/pull/66473 (`issue-tracking`, `patch`)
- https://github.com/vllm-project/vllm/issues/66422 (`issue-tracking`)
- https://github.com/vllm-project/vllm/releases/tag/v0.34.1rc0 (`patch`)
- https://github.com/vllm-project/vllm/commit/dfbda4bfc667d74e831075b6dbaf3caa5d659482 (`patch`)

## Affected packages

- `vllm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+vllm+in%3Atitle))
  - 0.34.0@master
  - 0.16.0@release-26.05
  - 0.34.0@release-26.11
- `pkgsRocm.vllm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.vllm+in%3Atitle))
  - 0.34.0@master
  - 0.16.0@release-26.05
  - 0.34.0@release-26.11
- `pkgsRocm.python3Packages.vllm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.python3Packages.vllm+in%3Atitle))
  - 0.16.0@release-26.05

## Affected package maintainers

@CertainLach, @daniel-fahey, @LunNova, @happysalada

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/596262
