From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The cstruct package before 6.3.0 for OCaml mishandles indexes.
Date: Fri, 11 Sep 2026 06:59:21 +0000
Message-ID: <562179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562179
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org//issues/NIXPKGS-2026-2561)

## [CVE-2026-89087](https://nvd.nist.gov/vuln/detail/CVE-2026-89087)

**7.3 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:L/I:L/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): Low (L)

**The cstruct package before 6.3.0 for OCaml mishandles indexes.**
The cstruct package before 6.3.0 for OCaml mishandles indexes.

### References

- https://osv.dev/vulnerability/OSEC-2026-20

### Affected packages

- `ocamlPackages.cstruct` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+ocamlPackages.cstruct+in%3Atitle+-%3E+in%3Atitle))
  - 6.2.0@nixos-26.05
  - 6.2.0@nixos-unstable
- `ocamlPackages_latest.cstruct` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+ocamlPackages_latest.cstruct+in%3Atitle+-%3E+in%3Atitle))
  - 6.2.0@nixos-26.05
  - 6.2.0@nixos-unstable
Affected package maintainers: cc @vbgl

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/562179
