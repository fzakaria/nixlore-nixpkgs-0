From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openFPGALoader has a heap buffer overflow in POFParser::parseSection() via crafted .pof file
Date: Wed, 08 Apr 2026 12:19:19 +0000
Message-ID: <507894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507894
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-35176](https://nvd.nist.gov/vuln/detail/CVE-2026-35176)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0974)

## Description

openFPGALoader is a utility for programming FPGAs. In 1.1.1 and earlier, a heap-buffer-overflow read vulnerability exists in POFParser::parseSection() that allows out-of-bounds heap memory access when parsing a crafted .pof file. No FPGA hardware is required to trigger this vulnerability.

## References

- [https://github.com/trabucayre/openFPGALoader/security/advisories/GHSA-9x7m-m8gv-px2j](https://github.com/trabucayre/openFPGALoader/security/advisories/GHSA-9x7m-m8gv-px2j) (`x_refsource_CONFIRM`)

**7.1 HIGH** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:H/I:N/A:H
- CVSS version: 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): High (H)

Affected packages
- `openfpgaloader` (1.0.0@nixos-25.11, 1.0.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/507894
