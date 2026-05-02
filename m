From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?An_issue_was_discovered_in_Prosody_before_0.12.6_and_1.0.0_?= =?utf-8?q?=E2=80=A6?=
Date: Sat, 02 May 2026 11:29:34 +0000
Message-ID: <515841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515841
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-43507](https://nvd.nist.gov/vuln/detail/CVE-2026-43507)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1359)
- affected package maintainers: cc @astro, @SuperSandro2000, @gshipunov, @toastal, @tanneberger, @mirror230469

## Description

An issue was discovered in Prosody before 0.12.6 and 1.0.0 through 13.0.0 before 13.0.5. A Denial of Service can occur via memory exhaustion caused by XML parsing resource amplification from unauthenticated connections.

## References

- https://www.openwall.com/lists/oss-security/2026/05/01/5
- https://prosody.im/security/advisory_735dd9d3/

**5.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:L
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)

Affected packages
- `prosody` (13.0.3@nixos-25.11, 13.0.3@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/515841
