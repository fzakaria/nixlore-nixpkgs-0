From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gradio-app gradio Audio Cache Key save_audio_to_cache weak hash
Date: Fri, 05 Jun 2026 08:17:16 +0000
Message-ID: <528277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528277
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1867)

## [CVE-2026-10783](https://nvd.nist.gov/vuln/detail/CVE-2026-10783)

**1.1 LOW** | CVSS:4.0/AV:L/AC:H/AT:N/PR:L/UI:N/VC:L/VI:N/VA:N/SC:N/SI:N/SA:N/E:P
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Exploit Maturity (E): POC (P)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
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

**gradio-app gradio Audio Cache Key save_audio_to_cache weak hash**
A security flaw has been discovered in gradio-app gradio 6.14.0. This affects the function save_audio_to_cache of the component Audio Cache Key Handler. Performing a manipulation results in use of weak hash. The attack must be initiated from a local position. The attack is considered to have high complexity. It is indicated that the exploitability is difficult. The exploit has been released to the public and may be used for attacks. The patch is named 13394. To fix this issue, it is recommended to deploy a patch.

### References

- [VDB-368140 | gradio-app gradio Audio Cache Key save_audio_to_cache weak hash](https://vuldb.com/vuln/368140) (`vdb-entry`, `technical-description`)
- https://github.com/gradio-app/gradio/issues/13395 (`issue-tracking`, `exploit`)
- https://github.com/gradio-app/gradio/pull/13394 (`issue-tracking`, `patch`)

### Affected packages

- `python313Packages.gradio` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.gradio+in%3Atitle+-%3E+in%3Atitle))
  - 6.9.0@nixos-26.05
  - 6.9.0@nixos-unstable
- `python314Packages.gradio` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.gradio+in%3Atitle+-%3E+in%3Atitle))
  - 6.9.0@nixos-26.05
  - 6.9.0@nixos-unstable
Affected package maintainers: cc @pbsds

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/528277
