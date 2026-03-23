From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?SOGo_before_5.12.5_is_prone_to_a_XSS_vulnerability_with_?= =?utf-8?q?=E2=80=A6?=
Date: Mon, 23 Mar 2026 11:23:48 +0000
Message-ID: <502537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502537
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2025-71276](https://nvd.nist.gov/vuln/detail/CVE-2025-71276)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0690)
- affected package maintainers: cc @jceb

## Description

SOGo before 5.12.5 is prone to a XSS vulnerability with events, tasks, and contacts categories.

**6.4 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:C/C:L/I:L/A:N
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): None (N)

Affected packages
- `sogo` (5.12.4@nixos-25.11, 5.12.4@nixos-unstable)

## Additional comment
```
Upstream patch: https://github.com/Alinto/sogo/commit/e9b3f2a43d7557e8416f6749df4ab4f9128af2d1
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/502537
