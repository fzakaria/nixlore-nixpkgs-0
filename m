From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Buffer_Overflow_Vulnerability_in_libcdio_v2.1.0_allows_an_attac?= =?utf-8?q?ker_to_=E2=80=A6?=
Date: Wed, 21 Jan 2026 19:35:56 +0000
Message-ID: <482397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482397
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2024-36600](https://nvd.nist.gov/vuln/detail/CVE-2024-36600)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0075)

## Description

Buffer Overflow Vulnerability in libcdio v2.1.0 allows an attacker to execute arbitrary code via a crafted ISO 9660 image file.

CVSS CVSS:3.1/AV:L/AC:L/PR:N/UI:N/S:U/C:H/I:H/A:H
- CVSS version: 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)

Affected packages
- `libcdio` (2.2.0@nixos-25.05, 2.2.0@nixos-unstable)

## Additional comment
```
Upstream fix: https://github.com/libcdio/libcdio/commit/417478a7474af41c27ab3f876f31783fa06a5dbc
Fixed in 2.3.0: https://github.com/libcdio/libcdio/releases/tag/2.3.0
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/482397
