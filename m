From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?uriparser_before_1.0.1_has_numeric_truncation_in_text_range_com?= =?utf-8?q?parison,_=E2=80=A6?=
Date: Tue, 28 Apr 2026 12:10:21 +0000
Message-ID: <514398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514398
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-42371](https://nvd.nist.gov/vuln/detail/CVE-2026-42371)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1280)

## Description

uriparser before 1.0.1 has numeric truncation in text range comparison, if an application accepts URIs with a length in gigabytes.

## References

- https://github.com/uriparser/uriparser/pull/298
- http://www.openwall.com/lists/oss-security/2026/04/27/2

**5.1 MEDIUM** | CVSS:3.1/AV:L/AC:H/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version: 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)

Affected packages
- `uriparser` (1.0.0@nixos-25.11, 1.0.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/514398
