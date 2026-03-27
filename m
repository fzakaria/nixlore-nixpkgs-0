From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?In_TigerVNC_before_1.16.2,_Image.cxx_in_x0vncserver_allows_othe?= =?utf-8?q?r_users_=E2=80=A6?=
Date: Fri, 27 Mar 2026 11:36:38 +0000
Message-ID: <504037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504037
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-34352](https://nvd.nist.gov/vuln/detail/CVE-2026-34352)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0786)

## Description

In TigerVNC before 1.16.2, Image.cxx in x0vncserver allows other users to observe or manipulate the screen contents, or cause an application crash, because of incorrect permissions.

**8.5 HIGH** | CVSS:3.1/AV:L/AC:L/PR:N/UI:N/S:C/C:H/I:L/A:L
- CVSS version: 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): Low (L)
- Availability (A): Low (L)

Affected packages
- `tigervnc` (1.15.0@nixos-25.11, 1.16.0@nixos-unstable)

## Additional comment
```
Upstream announce: https://groups.google.com/g/tigervnc-announce/c/anHL9WLshLI
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/504037
