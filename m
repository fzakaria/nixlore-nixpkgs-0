From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenCV through 4.14.0 and 5.0.0 through 5.1.0 Infinite Loop via YAMLParser::parse
Date: Wed, 25 Nov 2026 07:45:02 +0000
Message-ID: <592893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/592893
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3621)

## [CVE-2026-135290](https://tracker.security.nixos.org/suggestions/by-id/77933) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-135290))

**6.8 MEDIUM** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:P/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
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

**OpenCV through 4.14.0 and 5.0.0 through 5.1.0 Infinite Loop via YAMLParser::parse**
OpenCV through 4.14.0 and 5.0.0 through 5.1.0 contains an infinite loop vulnerability in YAMLParser::parse that allows attackers to cause denial of service via crafted YAML dash lines. Attackers can supply YAML files with a non-separator '-' line after the first document, opened through cv::FileStorage, to hang the thread at full CPU.

### References

- https://github.com/opencv/opencv/pull/31041 (`patch`, `issue-tracking`)
- https://github.com/opencv/opencv/commit/ede3313ae7157662b6c038adf758ad409cfedf40 (`patch`)
- https://issues.oss-fuzz.com/issues/492921270 (`issue-tracking`)
- https://github.com/opencv/opencv/blob/4.14.0/modules/core/src/persistence_yml.cpp#L797-L825 (`technical-description`)
- https://github.com/opencv/opencv/blob/5.1.0/modules/core/src/persistence_yml.cpp#L820-L851 (`technical-description`)
- [VulnCheck Advisory: OpenCV through 4.14.0 and 5.0.0 through 5.1.0 Infinite Loop via YAMLParser::parse](https://www.vulncheck.com/advisories/opencv-through-4.14.0-and-5.0.0-through-5.1.0-infinite-loop-via-yamlparser-parse) (`third-party-advisory`)

## Affected packages

- `opencv` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+opencv+in%3Atitle))
  - 4.13.0@master
  - 4.13.0@release-26.05
- `opencv4` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+opencv4+in%3Atitle))
  - 4.13.0@master
  - 4.13.0@release-26.05
- `opencv4WithoutCuda` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+opencv4WithoutCuda+in%3Atitle))
  - 4.13.0@master
  - 4.13.0@release-26.05
- `python313Packages.opencv4` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.opencv4+in%3Atitle))
  - 4.13.0@master
  - 4.13.0@release-26.05
- `python314Packages.opencv4` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.opencv4+in%3Atitle))
  - 4.13.0@master
  - 4.13.0@release-26.05
- `python313Packages.opencv4Full` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.opencv4Full+in%3Atitle))
  - 4.13.0@master
  - 4.13.0@release-26.05
- `python314Packages.opencv4Full` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.opencv4Full+in%3Atitle))
  - 4.13.0@master
  - 4.13.0@release-26.05
- `python313Packages.opencv-python` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.opencv-python+in%3Atitle))
  - 4.13.0@master
  - 4.13.0@release-26.05
- `python314Packages.opencv-python` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.opencv-python+in%3Atitle))
  - 4.13.0@master
  - 4.13.0@release-26.05
- `pkgsRocm.python3Packages.opencv4Full` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.python3Packages.opencv4Full+in%3Atitle))
  - 4.13.0@master
  - 4.13.0@release-26.05
- `python313Packages.opencv-contrib-python` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.opencv-contrib-python+in%3Atitle))
  - 4.13.0@master
  - 4.13.0@release-26.05
- `python314Packages.opencv-contrib-python` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.opencv-contrib-python+in%3Atitle))
  - 4.13.0@master
  - 4.13.0@release-26.05
- `python313Packages.opencv-python-headless` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.opencv-python-headless+in%3Atitle))
  - 4.13.0@master
  - 4.13.0@release-26.05
- `python314Packages.opencv-python-headless` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.opencv-python-headless+in%3Atitle))
  - 4.13.0@master
  - 4.13.0@release-26.05

## Affected package maintainers

@basvandijk

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/592893
