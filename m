From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?An_integer_overflow_vulnerability_exists_in_the_uncompressed=5F?= =?utf-8?q?fp=5Fdng=5Fload=5Fraw_functionality_of_=E2=80=A6?=
Date: Wed, 08 Apr 2026 12:22:41 +0000
Message-ID: <507931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507931
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-24450](https://nvd.nist.gov/vuln/detail/CVE-2026-24450)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1010)

## Description

An integer overflow vulnerability exists in the uncompressed_fp_dng_load_raw functionality of LibRaw Commit 8dc68e2. A specially crafted malicious file can lead to a heap buffer overflow. An attacker can provide a malicious file to trigger this vulnerability.

## References

- [https://talosintelligence.com/vulnerability_reports/TALOS-2026-2363](https://talosintelligence.com/vulnerability_reports/TALOS-2026-2363)
- https://www.talosintelligence.com/vulnerability_reports/TALOS-2026-2363

**8.1 HIGH** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:H/I:H/A:H
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)

Affected packages
- `libraw` (0.21.4@nixos-25.11, 0.21.5b@nixos-unstable)

## Additional comment
```
Patch: https://github.com/LibRaw/LibRaw/commit/a58727c1a3cfef4101700e546a6a661c6a299d97
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/507931
