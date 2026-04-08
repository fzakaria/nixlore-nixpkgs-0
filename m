From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?A_heap-based_buffer_overflow_vulnerability_exists_in_the_lossle?= =?utf-8?q?ss=5Fjpeg=5Fload=5Fraw_functionality_=E2=80=A6?=
Date: Wed, 08 Apr 2026 12:22:38 +0000
Message-ID: <507929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507929
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-21413](https://nvd.nist.gov/vuln/detail/CVE-2026-21413)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1008)

## Description

A heap-based buffer overflow vulnerability exists in the lossless_jpeg_load_raw functionality of LibRaw Commit 0b56545 and Commit d20315b. A specially crafted malicious file can lead to a heap buffer overflow. An attacker can provide a malicious file to trigger this vulnerability.

## References

- [https://talosintelligence.com/vulnerability_reports/TALOS-2026-2331](https://talosintelligence.com/vulnerability_reports/TALOS-2026-2331)
- https://www.talosintelligence.com/vulnerability_reports/TALOS-2026-2331

**9.8 CRITICAL** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:H/A:H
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
- `libraw` (0.21.4@nixos-25.11, 0.21.5b@nixos-unstable)

## Additional comment
```
Patch: https://github.com/LibRaw/LibRaw/commit/32c7b783de262f21fa5e3f58a59031edf23ab3cb
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/507929
