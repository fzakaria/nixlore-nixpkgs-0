From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?ping_in_iputils_through_20240905_allows_a_denial_of_service_?= =?utf-8?q?=E2=80=A6?=
Date: Tue, 27 Jan 2026 17:42:20 +0000
Message-ID: <484453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484453
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2025-47268](https://nvd.nist.gov/vuln/detail/CVE-2025-47268)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0089)
- affected package maintainers: cc @primeos

## Description

ping in iputils through 20240905 allows a denial of service (application error or incorrect data collection) via a crafted ICMP Echo Reply packet, because of a signed 64-bit integer overflow in timestamp multiplication.

CVSS CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:L/A:L
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): Low (L)

Affected packages
- `iputils` (20250605@nixos-25.05, 20250605@nixos-unstable)

## Additional comment
```
Upstream patch/advisory: https://github.com/iputils/iputils/commit/070cfacd7348386173231fb16fad4983d4e6ae40
Release notes: https://github.com/iputils/iputils/releases/tag/20250602
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/484453
