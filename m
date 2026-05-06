From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?mutt_before_2.3.2_has_an_infinite_loop_in_data=5Fobject=5Fto=5F?= =?utf-8?q?stream_in_=E2=80=A6?=
Date: Wed, 06 May 2026 07:08:31 +0000
Message-ID: <517166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517166
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-43863](https://nvd.nist.gov/vuln/detail/CVE-2026-43863)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1382)
- affected package maintainers: cc @rnhmjoj

## Description

mutt before 2.3.2 has an infinite loop in data_object_to_stream in crypt-gpgme.c.

## References

- https://github.com/muttmua/mutt/commit/fdc04a171777327218a1e78db504926c388b48c4

**3.7 LOW** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:N/I:N/A:L
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)

Affected packages
- `mutt` (2.2.16@nixos-25.11, 2.3.2@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/517166
