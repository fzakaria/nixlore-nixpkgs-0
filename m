From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: janeczku Calibre-Web Endpoint kobo_auth.py generate_auth_token improper authorization
Date: Mon, 04 May 2026 11:11:07 +0000
Message-ID: <516454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516454
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-7709](https://nvd.nist.gov/vuln/detail/CVE-2026-7709)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1369)
- affected package maintainers: cc @pborzenkov

## Description

A vulnerability was identified in janeczku Calibre-Web up to 0.6.26. The impacted element is the function generate_auth_token of the file cps/kobo_auth.py of the component Endpoint. Such manipulation of the argument user_id leads to improper authorization. The attack may be launched remotely. The exploit is publicly available and might be used. The vendor was contacted early about this disclosure but did not respond in any way.

## References

- [VDB-360885 | janeczku Calibre-Web Endpoint kobo_auth.py generate_auth_token improper authorization](https://vuldb.com/vuln/360885) (`vdb-entry`, `technical-description`)
- https://drive.google.com/drive/folders/1rosrcfxcHrQM7_GOiBwzY_GnCfXoFuVR?usp=drive_link (`exploit`)

**6.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:L/I:L/A:L/E:P/RL:X/RC:R
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): Low (L)
- Exploit Code Maturity (E): Proof-of-Concept (P)
- Remediation Level (RL): Not Defined (X)
- Report Confidence (RC): Reasonable (R)

Affected packages
- `calibre-web` (0.6.25@nixos-25.11, 0.6.26-unstable-2026-03-01@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/516454
