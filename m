From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?GNU_Emacs_31.1_contains_a_code_injection_vulnerability_in_its_?= =?utf-8?q?=E2=80=A6?=
Date: Thu, 19 Nov 2026 12:32:30 +0000
Message-ID: <590427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590427
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3562)

## [CVE-2026-131959](https://tracker.security.nixos.org/suggestions/by-id/74948) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-131959))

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

**GNU Emacs 31.1 contains a code injection vulnerability in its …**
GNU Emacs 31.1 contains a code injection vulnerability in its handling of directory-local variables. A crafted .dir-locals.el can supply a (REGEXP FUNCTION t) entry in auto-mode-alist; when a matching file is opened, Emacs calls FUNCTION before set-auto-mode--dir-local-valid-p validates it, executing arbitrary Emacs Lisp with the privileges of the Emacs process. (Emacs 30.2 is unaffected.)

### References

- https://www.openwall.com/lists/oss-security/2026/11/11/7
- https://cgit.git.savannah.gnu.org/cgit/emacs.git/commit/?id=205ae0b0583dbfe09e258164adbc49e130645221
- https://x3r0day.github.io (`third-party-advisory`)
- https://debbugs.gnu.org/82213

## Affected packages

- `emacs` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+emacs+in%3Atitle))
  - 31.1@master
  - 30.2@release-26.05
- `emacs31` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+emacs31+in%3Atitle))
  - 31.1@master
- `emacs-gtk` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+emacs-gtk+in%3Atitle))
  - 31.1@master
  - 30.2@release-26.05
- `emacs-nox` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+emacs-nox+in%3Atitle))
  - 31.1@master
  - 30.2@release-26.05
- `emacs-pgtk` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+emacs-pgtk+in%3Atitle))
  - 31.1@master
  - 30.2@release-26.05
- `emacs31-nox` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+emacs31-nox+in%3Atitle))
  - 31.1@master
- `emacs31-gtk3` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+emacs31-gtk3+in%3Atitle))
  - 31.1@master
- `emacs31-pgtk` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+emacs31-pgtk+in%3Atitle))
  - 31.1@master

## Affected package maintainers

@adisbladis, @AndersonTorres, @jian-lin, @jwiegley, @panchoh

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/590427
