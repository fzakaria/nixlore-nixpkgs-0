From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?A_out-of-bounds_read_vulnerability_exists_in_the_vtkChacoReader?= =?utf-8?q?_InputGraph2_functionality_=E2=80=A6?=
Date: Fri, 30 Oct 2026 08:37:33 +0000
Message-ID: <580850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580850
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3238)

## [CVE-2026-9535](https://tracker.security.nixos.org/suggestions/by-id/63905) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-9535))

**8.2 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:L/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**A out-of-bounds read vulnerability exists in the vtkChacoReader InputGraph2 functionality …**
A out-of-bounds read vulnerability exists in the vtkChacoReader InputGraph2 functionality of vtk (version(s): 9.6.1). A specially crafted chaco can lead to an out-of-bounds read. An attacker can provide a malicious file to trigger this vulnerability.

### References

- [https://talosintelligence.com/vulnerability_reports/TALOS-2026-2423](https://talosintelligence.com/vulnerability_reports/TALOS-2026-2423)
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

## Affected package maintainers

@qbisi

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/580850
