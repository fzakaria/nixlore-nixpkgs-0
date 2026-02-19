From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Jenkins_2.550_and_earlier,_LTS_2.541.1_and_earlier_accepts_Run_?= =?utf-8?q?=E2=80=A6?=
Date: Thu, 19 Feb 2026 09:54:06 +0000
Message-ID: <492032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/492032
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-27100](https://nvd.nist.gov/vuln/detail/CVE-2026-27100)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0272)

## Description

Jenkins 2.550 and earlier, LTS 2.541.1 and earlier accepts Run Parameter values that refer to builds the user submitting the build does not have access to, allowing attackers with Item/Build and Item/Configure permission to obtain information about the existence of jobs, the existence of builds, and if a specified build exists, its display name.

CVSS CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:L/I:N/A:N
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)

Affected packages
- `jenkins` (2.541.1@nixos-25.11, 2.541.1@nixos-unstable)

## Additional comment
```
Upstream advisory: https://www.jenkins.io/security/advisory/2026-02-18/
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/492032
