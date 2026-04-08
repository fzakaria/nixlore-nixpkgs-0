From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?A_heap-based_buffer_overflow_vulnerability_exists_in_the_HuffTa?= =?utf-8?q?ble::initval_functionality_=E2=80=A6?=
Date: Wed, 08 Apr 2026 12:21:00 +0000
Message-ID: <507900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507900
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-20911](https://nvd.nist.gov/vuln/detail/CVE-2026-20911)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0980)

## Description

A heap-based buffer overflow vulnerability exists in the HuffTable::initval functionality of LibRaw Commit 0b56545 and Commit d20315b. A specially crafted malicious file can lead to a heap buffer overflow. An attacker can provide a malicious file to trigger this vulnerability.

## References

- [https://talosintelligence.com/vulnerability_reports/TALOS-2026-2330](https://talosintelligence.com/vulnerability_reports/TALOS-2026-2330)
- https://www.talosintelligence.com/vulnerability_reports/TALOS-2026-2330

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
Upstream patch: https://github.com/LibRaw/LibRaw/commit/a6734e867b19d75367c05f872ac26322464e3995
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/507900
