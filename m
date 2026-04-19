From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firebird: Information leak vulnerability in firebird3 client when used with newer server
Date: Sun, 19 Apr 2026 15:26:34 +0000
Message-ID: <511457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511457
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2025-65104](https://nvd.nist.gov/vuln/detail/CVE-2025-65104)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1188)
- affected package maintainers: cc @bbenno, @MarcWeber

## Description

Firebird is an open-source relational database management system. In versions FB3 of the client library placed incorrect data length values into XSQLDA fields when communicating with FB4 or higher servers, resulting in an information leak. This issue is fixed by upgrading to the FB4 client or higher.

## References

- [https://github.com/FirebirdSQL/firebird/security/advisories/GHSA-mfpr-9886-xjhg](https://github.com/FirebirdSQL/firebird/security/advisories/GHSA-mfpr-9886-xjhg) (`x_refsource_CONFIRM`)

**7.9 HIGH** | CVSS:3.1/AV:L/AC:L/PR:L/UI:N/S:C/C:L/I:H/A:L
- CVSS version: 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): Low (L)
- Integrity (I): High (H)
- Availability (A): Low (L)

Affected packages
- `firebird_3` (3.0.13@nixos-25.11, 3.0.13@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/511457
