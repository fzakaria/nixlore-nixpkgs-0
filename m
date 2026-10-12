From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?GNU_Emacs_before_31.2_(and_TRAMP_through_2.8.2)_allows_OS_?= =?utf-8?q?=E2=80=A6?=
Date: Mon, 12 Oct 2026 15:00:06 +0000
Message-ID: <573231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/573231
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2980)

## [CVE-2026-108976](https://tracker.security.nixos.org/suggestions/by-id/51247) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-108976))

**7.8 HIGH** | CVSS:3.1/AV:L/AC:L/PR:L/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**GNU Emacs before 31.2 (and TRAMP through 2.8.2) allows OS …**
GNU Emacs before 31.2 (and TRAMP through 2.8.2) allows OS command injection via a filename because tramp-user-regexp has an incomplete list of disallowed inputs. NOTE: this issue exists because of an incomplete fix for CVE-2026-79992.

### References

- https://ftp.gnu.org/gnu/tramp/tramp-2.8.2.tar.gz (`product`)
- https://www.openwall.com/lists/oss-security/2026/10/11/1 (`patch`)
- https://www.openwall.com/lists/oss-security/2026/08/21/1 (`related`)

## Affected packages

- `emacs` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+emacs+in%3Atitle+-%3E+in%3Atitle))
  - 31.1@master
  - 30.2@release-25.11
  - 30.2@release-26.05
- `emacs31` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+emacs31+in%3Atitle+-%3E+in%3Atitle))
  - 31.1@master

## Affected package maintainers

@jwiegley, @AndersonTorres, @panchoh, @jian-lin, @adisbladis

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/573231
