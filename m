From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gimp: gimp: out-of-bounds read in psd alpha channel arrays in add_merged_image
Date: Tue, 01 Dec 2026 20:52:08 +0000
Message-ID: <596259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596259
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3743)

## [CVE-2026-138781](https://tracker.security.nixos.org/suggestions/by-id/81013) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-138781))

**7.8 HIGH** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Gimp: gimp: out-of-bounds read in psd alpha channel arrays in add_merged_image**
A flaw was found in the file-psd plugin in GIMP. Incorrect bounds checks when loading PSD alpha channel metadata can cause an out-of-bounds read. Opening a crafted PSD file can crash the application and may allow arbitrary code execution.

### References

- [RHBZ#2586075](https://bugzilla.redhat.com/show_bug.cgi?id=2586075) (`x_refsource_REDHAT`, `issue-tracking`)
- https://access.redhat.com/security/cve/CVE-2026-138781 (`x_refsource_REDHAT`, `vdb-entry`)
- https://gitlab.gnome.org/GNOME/gimp/-/work_items/17021
- https://gitlab.gnome.org/GNOME/gimp/-/commit/7a5814cf73a6cde176d1ed9c104504fa18b9c5a3

## Affected packages

- `gimp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gimp+in%3Atitle))
  - 3.2.8@master
  - 3.0.8@release-26.05
  - 3.2.8@release-26.11
- `gimp2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gimp2+in%3Atitle))
  - 2.10.38@release-26.05
- `gimp3` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gimp3+in%3Atitle))
  - 3.2.8@master
  - 3.0.8@release-26.05
  - 3.2.8@release-26.11
- `gimpPlugins.gimp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gimpPlugins.gimp+in%3Atitle))
  - 3.2.8@master
  - 3.0.8@release-26.05
  - 3.2.8@release-26.11
- `gimp-with-plugins` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gimp-with-plugins+in%3Atitle))
  - 3.2.8@master
  - 3.0.8@release-26.05
  - 3.2.8@release-26.11
- `gimp2Plugins.gimp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gimp2Plugins.gimp+in%3Atitle))
  - 2.10.38@release-26.05
- `gimp2-with-plugins` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gimp2-with-plugins+in%3Atitle))
  - 2.10.38@release-26.05
- `gimp3-with-plugins` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gimp3-with-plugins+in%3Atitle))
  - 3.2.8@master
  - 3.0.8@release-26.05
  - 3.2.8@release-26.11

## Affected package maintainers

@jtojnar, @bddvlpr

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/596259
