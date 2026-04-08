From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?A_heap-based_buffer_overflow_vulnerability_exists_in_the_x3f=5F?= =?utf-8?q?thumb=5Floader_functionality_=E2=80=A6?=
Date: Wed, 08 Apr 2026 12:22:22 +0000
Message-ID: <507923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507923
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-20889](https://nvd.nist.gov/vuln/detail/CVE-2026-20889)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1002)

## Description

A heap-based buffer overflow vulnerability exists in the x3f_thumb_loader functionality of LibRaw Commit d20315b. A specially crafted malicious file can lead to a heap buffer overflow. An attacker can provide a malicious file to trigger this vulnerability.

## References

- [https://talosintelligence.com/vulnerability_reports/TALOS-2026-2358](https://talosintelligence.com/vulnerability_reports/TALOS-2026-2358)
- https://www.talosintelligence.com/vulnerability_reports/TALOS-2026-2358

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
Upstream patch: https://github.com/LibRaw/LibRaw/commit/657b68d20456eaeb9639976f328827195ff41383
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/507923
