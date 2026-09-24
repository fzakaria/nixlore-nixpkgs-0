From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Emacs: emacs: arbitrary code execution, incomplete fix for cve-2024-53920
Date: Thu, 24 Sep 2026 08:51:44 +0000
Message-ID: <566436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/566436
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2735)

## [CVE-2026-96442](https://nvd.nist.gov/vuln/detail/CVE-2026-96442)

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

**Emacs: emacs: arbitrary code execution, incomplete fix for cve-2024-53920**
A code execution flaw was found in Emacs, affecting versions prior to 31.2. The Flymake mode using language backends other than Lisp would execute arbitrary code from the edited file while performing syntax checking. Viewing or editing untrusted files using Emacs could lead to arbitrary code execution with the privileges of the user running Emacs.

### References

- https://access.redhat.com/security/cve/CVE-2026-96442 (`x_refsource_REDHAT`, `vdb-entry`)
- [RHBZ#2537347](https://bugzilla.redhat.com/show_bug.cgi?id=2537347) (`issue-tracking`, `x_refsource_REDHAT`)
- https://github.com/emacs-mirror/emacs/commit/135e6f63f08fee3d374fa1a5187bce941a2d3e3c
- https://github.com/emacs-mirror/emacs/commit/abc802ee2eb0b1663349ddf22a461f8e54a383fb
- https://www.openwall.com/lists/oss-security/2026/09/14/1

### Affected packages

- `emacs` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+emacs+in%3Atitle+-%3E+in%3Atitle))
- `emacs30` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+emacs30+in%3Atitle+-%3E+in%3Atitle))
- `emacs31` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+emacs31+in%3Atitle+-%3E+in%3Atitle))
- `emacs-gtk` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+emacs-gtk+in%3Atitle+-%3E+in%3Atitle))
- `emacs-nox` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+emacs-nox+in%3Atitle+-%3E+in%3Atitle))
- `emacs30-nox` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+emacs30-nox+in%3Atitle+-%3E+in%3Atitle))
- `emacs31-nox` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+emacs31-nox+in%3Atitle+-%3E+in%3Atitle))
- `emacs30-gtk3` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+emacs30-gtk3+in%3Atitle+-%3E+in%3Atitle))
- `emacs30-pgtk` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+emacs30-pgtk+in%3Atitle+-%3E+in%3Atitle))
- `emacs31-gtk3` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+emacs31-gtk3+in%3Atitle+-%3E+in%3Atitle))
- `emacs31-pgtk` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+emacs31-pgtk+in%3Atitle+-%3E+in%3Atitle))
- `emacs-macport` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+emacs-macport+in%3Atitle+-%3E+in%3Atitle))
- `emacs30-macport` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+emacs30-macport+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @jian-lin, @panchoh, @adisbladis, @AndersonTorres, @jwiegley, @kfiz

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/566436
