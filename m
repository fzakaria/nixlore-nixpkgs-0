From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?In_libexif_through_0.6.25,_an_unsigned_32bit_integer_overflow_i?= =?utf-8?q?n_=E2=80=A6?=
Date: Mon, 13 Apr 2026 10:49:11 +0000
Message-ID: <509517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509517
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-40385](https://nvd.nist.gov/vuln/detail/CVE-2026-40385)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1076)

## Description

In libexif through 0.6.25, an unsigned 32bit integer overflow in Nikon MakerNote handling could be used by local attackers to cause crashes or information leaks. This only affects 32bit systems.

## References

- https://github.com/libexif/libexif/commit/93003b93e50b3d259bd2227d8775b73a53c35d58

**4.0 MEDIUM** | CVSS:3.1/AV:L/AC:H/PR:N/UI:N/S:U/C:L/I:N/A:L
- CVSS version: 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): Low (L)

Affected packages
- `libexif` (0.6.25@nixos-25.11, 0.6.25@nixos-unstable)

## Additional comment
```
No tier 1 or tier 2 support of 32 bits systems.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/509517
