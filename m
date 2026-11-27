From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Assimp 6.0.0 through 6.0.6 Out-of-Bounds Access via glTF2Exporter::ExportMeshes
Date: Fri, 27 Nov 2026 14:01:22 +0000
Message-ID: <594181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/594181
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3716)

## [CVE-2026-136198](https://tracker.security.nixos.org/suggestions/by-id/78680) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-136198))

**6.9 MEDIUM** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:P/VC:L/VI:L/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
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

**Assimp 6.0.0 through 6.0.6 Out-of-Bounds Access via glTF2Exporter::ExportMeshes**
Assimp 6.0.0 through 6.0.6 contains an invalid mesh reference vulnerability in glTF2Exporter::ExportMeshes that causes out-of-bounds access when meshes without faces are skipped during export. Attackers can supply a PLY point cloud or degenerate glTF 2.0 TRIANGLE_STRIP model exported to gltf2 or glb2 to crash the application or trigger out-of-bounds memory reads and writes.

### References

- https://github.com/assimp/assimp/issues/7059 (`issue-tracking`)
- https://github.com/assimp/assimp/blob/v6.0.6/code/AssetLib/glTF2/glTF2Exporter.cpp#L1215-L1219 (`technical-description`)
- https://github.com/assimp/assimp/blob/v6.0.6/code/AssetLib/glTF2/glTF2Exporter.cpp#L1553 (`technical-description`)
- https://github.com/assimp/assimp/blob/v6.0.6/code/AssetLib/glTF2/glTF2Exporter.cpp#L1486-L1505 (`technical-description`)
- [VulnCheck Advisory: Assimp 6.0.0 through 6.0.6 Out-of-Bounds Access via glTF2Exporter::ExportMeshes](https://www.vulncheck.com/advisories/assimp-6.0.0-through-6.0.6-out-of-bounds-access-via-gltf2exporter-exportmeshes) (`third-party-advisory`)

## Affected packages

- `assimp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+assimp+in%3Atitle))
  - 6.0.5@master
  - 6.0.5@release-26.05
  - 6.0.5@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/594181
