From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?In_udev_in_systemd_before_260,_local_root_execution_can_?= =?utf-8?q?=E2=80=A6?=
Date: Sat, 11 Apr 2026 08:36:04 +0000
Message-ID: <508870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508870
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-40225](https://nvd.nist.gov/vuln/detail/CVE-2026-40225)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1041)
- affected package maintainers: cc @aanderse, @LordGrimmauld, @infinisil, @nikstur, @arianvp, @balsoft, @pyrox0, @flokli, @ElvishJerricco

## Description

In udev in systemd before 260, local root execution can occur via malicious hardware devices and unsanitized kernel output.

## References

- https://github.com/systemd/systemd/security/advisories/GHSA-vpfq-8p5f-jcqx

**6.4 MEDIUM** | CVSS:3.1/AV:P/AC:H/PR:N/UI:N/S:U/C:H/I:H/A:H
- CVSS version: 3.1
- Attack Vector (AV): Physical (P)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)

Affected packages
- `udev` (258.5@nixos-25.11, 259.3@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/508870
