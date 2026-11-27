From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ONNX ONNXMLTools Model Visualization visualize.py get_set_node cross site scripting
Date: Fri, 27 Nov 2026 13:49:28 +0000
Message-ID: <594113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/594113
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3650)

## [CVE-2026-137667](https://tracker.security.nixos.org/suggestions/by-id/80016) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-137667))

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

**ONNX ONNXMLTools Model Visualization visualize.py get_set_node cross site scripting**
A vulnerability was detected in ONNX ONNXMLTools up to 1.16.0. This affects the function get_set_node of the file onnxmltools/utils/visualize.py of the component Model Visualization. The manipulation results in cross site scripting. The attack can be executed remotely. The exploit is now public and may be used. The pull request to fix this issue awaits acceptance.

### References

- [VDB-444607 | ONNX ONNXMLTools Model Visualization visualize.py get_set_node cross site scripting](https://vuldb.com/vuln/444607) (`technical-description`, `vdb-entry`)
- [VDB-444607 | CTI Indicators (IOB, IOC, TTP, IOA)](https://vuldb.com/vuln/444607/cti) (`permissions-required`, `signature`)
- [CVE-2026-137667 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-137667) (`third-party-advisory`)
- [Submit #1064376 | ONNX ONNXMLTools 1.16.0 (latest release) and master commit cf608be4 Cross Site Scripting](https://vuldb.com/submit/1064376) (`third-party-advisory`)
- https://github.com/onnx/onnxmltools/issues/815 (`issue-tracking`)
- https://github.com/onnx/onnxmltools/pull/817 (`issue-tracking`, `patch`)
- https://github.com/user-attachments/files/34132353/poc.zip (`exploit`)
- https://github.com/onnx/onnxmltools/ (`product`)

## Affected packages

- `python313Packages.onnxmltools` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.onnxmltools+in%3Atitle))
  - 1.16.0@master
  - 1.16.0@release-26.05
  - 1.16.0@release-26.11
- `python314Packages.onnxmltools` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.onnxmltools+in%3Atitle))
  - 1.16.0@master
  - 1.16.0@release-26.05
  - 1.16.0@release-26.11

## Affected package maintainers

@happysalada

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/594113
