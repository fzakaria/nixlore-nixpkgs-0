From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?telnetd_in_GNU_Inetutils_through_2.7_allows_remote_authenticati?= =?utf-8?q?on_bypass_=E2=80=A6?=
Date: Fri, 23 Jan 2026 09:31:05 +0000
Message-ID: <482983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482983
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-24061](https://nvd.nist.gov/vuln/detail/CVE-2026-24061)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0082)
- affected package maintainers: cc @matthewbauer

## Description

telnetd in GNU Inetutils through 2.7 allows remote authentication bypass via a "-f root" value for the USER environment variable.

CVSS CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:H/A:H
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)

Affected packages
- `inetutils` (2.6@nixos-25.05, 2.6@nixos-unstable)

## Additional comment
```
Upstream advisory: https://lists.gnu.org/archive/html/bug-inetutils/2026-01/msg00004.html
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/482983
