From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Libxml2: libxml2: null pointer dereference parsing nextcatalog without catalog attribute
Date: Fri, 18 Sep 2026 09:39:25 +0000
Message-ID: <564518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564518
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org//issues/NIXPKGS-2026-2648)

## [CVE-2026-76781](https://nvd.nist.gov/vuln/detail/CVE-2026-76781)

**5.5 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Libxml2: libxml2: null pointer dereference parsing nextcatalog without catalog attribute**
A flaw was found in libxml2. A local user or an attacker providing a specially crafted XML catalog can trigger a NULL pointer dereference during XML catalog parsing. This occurs when a `nextCatalog` element lacks its mandatory `catalog` attribute, leading to the application crashing and causing a Denial of Service (DoS).

### References

- https://access.redhat.com/security/cve/CVE-2026-76781 (`vdb-entry`, `x_refsource_REDHAT`)
- [RHBZ#2519776](https://bugzilla.redhat.com/show_bug.cgi?id=2519776) (`issue-tracking`, `x_refsource_REDHAT`)
- https://gitlab.gnome.org/GNOME/libxml2/-/commit/c6324894
- https://gitlab.gnome.org/GNOME/libxml2/-/merge_requests/442

### Affected packages

- `libxml2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+libxml2+in%3Atitle+-%3E+in%3Atitle))
  - 2.15.3@nixos-26.05
  - 2.15.3@nixos-unstable
- `libxml2_13` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+libxml2_13+in%3Atitle+-%3E+in%3Atitle))
  - 2.13.9@nixos-26.05
  - 2.13.9@nixos-unstable
- `python313Packages.libxml2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.libxml2+in%3Atitle+-%3E+in%3Atitle))
  - 2.15.3@nixos-26.05
  - 2.15.3@nixos-unstable
- `python314Packages.libxml2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.libxml2+in%3Atitle+-%3E+in%3Atitle))
  - 2.15.3@nixos-26.05
  - 2.15.3@nixos-unstable
Affected package maintainers: cc @jtojnar, @gepbird

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/564518
