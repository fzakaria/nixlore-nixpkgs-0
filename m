From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?An_invalid_pointer_dereference_vulnerability_exists_in_the_vtkP?= =?utf-8?q?NGReader::vtkPNGReaderUpdate2_functionality_=E2=80=A6?=
Date: Fri, 30 Oct 2026 08:37:27 +0000
Message-ID: <580847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580847
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3235)

## [CVE-2026-42057](https://tracker.security.nixos.org/suggestions/by-id/63498) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-42057))

**7.5 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**An invalid pointer dereference vulnerability exists in the vtkPNGReader::vtkPNGReaderUpdate2 functionality …**
An invalid pointer dereference vulnerability exists in the vtkPNGReader::vtkPNGReaderUpdate2 functionality of vtk 9.6. A specially crafted .png file can lead to a denial of service. An attacker can provide a malicious file to trigger this vulnerability.

### References

- [https://talosintelligence.com/vulnerability_reports/TALOS-2026-2413](https://talosintelligence.com/vulnerability_reports/TALOS-2026-2413)
- [https://vtk.org/download/](https://vtk.org/download/)

## Affected packages

- `vtk` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+vtk+in%3Atitle+-%3E+in%3Atitle))
  - 9.5.2@master
  - 9.5.2@release-26.05
- `vtk_9` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+vtk_9+in%3Atitle+-%3E+in%3Atitle))
  - 9.5.2@master
  - 9.5.2@release-26.05
- `vtk_9_5` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+vtk_9_5+in%3Atitle+-%3E+in%3Atitle))
  - 9.5.2@master
  - 9.5.2@release-26.05
- `vtk_9_6` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+vtk_9_6+in%3Atitle+-%3E+in%3Atitle))
  - 9.6.2@master
  - 9.6.0@release-26.05
- `vtk-full` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+vtk-full+in%3Atitle+-%3E+in%3Atitle))
  - 9.5.2@master
  - 9.5.2@release-26.05
- `vtk_9_egl` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+vtk_9_egl+in%3Atitle+-%3E+in%3Atitle))
  - 9.5.2@master
  - 9.5.2@release-26.05
- `vtkWithQt6` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+vtkWithQt6+in%3Atitle+-%3E+in%3Atitle))
  - 9.5.2@master
  - 9.5.2@release-26.05
- `pkgsRocm.vtk` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.vtk+in%3Atitle+-%3E+in%3Atitle))
  - 9.5.2@master
  - 9.5.2@release-26.05
- `pkgsRocm.vtk_9_5` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.vtk_9_5+in%3Atitle+-%3E+in%3Atitle))
  - 9.5.2@master
  - 9.5.2@release-26.05
- `pkgsRocm.vtk_9_6` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.vtk_9_6+in%3Atitle+-%3E+in%3Atitle))
  - 9.6.2@master
- `pkgsRocm.vtk-full` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.vtk-full+in%3Atitle+-%3E+in%3Atitle))
  - 9.5.2@master
  - 9.5.2@release-26.05
- `pkgsRocm.vtkWithQt6` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.vtkWithQt6+in%3Atitle+-%3E+in%3Atitle))
  - 9.5.2@master
  - 9.5.2@release-26.05
- `python313Packages.vtk` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.vtk+in%3Atitle+-%3E+in%3Atitle))
  - 9.5.2@master
  - 9.5.2@release-26.05
- `python314Packages.vtk` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.vtk+in%3Atitle+-%3E+in%3Atitle))
  - 9.5.2@master
  - 9.5.2@release-26.05
- `pkgsRocm.python3Packages.vtk` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.python3Packages.vtk+in%3Atitle+-%3E+in%3Atitle))
  - 9.5.2@master
  - 9.5.2@release-26.05

## Affected package maintainers

@qbisi

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/580847
