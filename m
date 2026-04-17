From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?In_OCaml_opam_before_2.5.1,_a_.install_field_containing_a_?= =?utf-8?q?=E2=80=A6?=
Date: Fri, 17 Apr 2026 12:17:46 +0000
Message-ID: <510882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510882
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-41082](https://nvd.nist.gov/vuln/detail/CVE-2026-41082)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1151)

## Description

In OCaml opam before 2.5.1, a .install field containing a destination filepath can use ../ to reach a parent directory.

## References

- https://github.com/ocaml/opam/releases/tag/2.5.1
- https://github.com/ocaml/opam/pull/6897

**7.3 HIGH** | CVSS:3.1/AV:L/AC:L/PR:N/UI:N/S:U/C:L/I:H/A:L
- CVSS version: 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): High (H)
- Availability (A): Low (L)

Affected packages
- `opam` (2.4.1@nixos-25.11, 2.5.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/510882
