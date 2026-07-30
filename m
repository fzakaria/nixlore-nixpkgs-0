From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pgvector buffer overflow via integer wraparound in IVFFlat index build on 32-bit systems
Date: Thu, 30 Jul 2026 21:18:45 +0000
Message-ID: <547547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/547547
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2316)

## [CVE-2026-18022](https://nvd.nist.gov/vuln/detail/CVE-2026-18022)

**8.8 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**pgvector buffer overflow via integer wraparound in IVFFlat index build on 32-bit systems**
Integer wraparound in IVFFlat index build in pgvector before 0.8.6 allows a database user to write data out-of-bounds, which could lead to arbitrary code execution. Only 32-bit systems are affected.

### References

- https://github.com/pgvector/pgvector/issues/1006
- https://github.com/pgvector/pgvector/commit/636a92a3395d2e036ffd40d07aeb400a708ae104

### Affected packages

- `postgresqlPackages.pgvector` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresqlPackages.pgvector+in%3Atitle+-%3E+in%3Atitle))
  - 0.8.2@nixos-26.05
  - 0.8.3@nixos-unstable
- `postgresql14Packages.pgvector` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql14Packages.pgvector+in%3Atitle+-%3E+in%3Atitle))
  - 0.8.2@nixos-26.05
  - 0.8.3@nixos-unstable
- `postgresql15Packages.pgvector` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql15Packages.pgvector+in%3Atitle+-%3E+in%3Atitle))
  - 0.8.2@nixos-26.05
  - 0.8.3@nixos-unstable
- `postgresql16Packages.pgvector` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql16Packages.pgvector+in%3Atitle+-%3E+in%3Atitle))
  - 0.8.2@nixos-26.05
  - 0.8.3@nixos-unstable
- `postgresql17Packages.pgvector` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql17Packages.pgvector+in%3Atitle+-%3E+in%3Atitle))
  - 0.8.2@nixos-26.05
  - 0.8.3@nixos-unstable
- `postgresql18Packages.pgvector` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql18Packages.pgvector+in%3Atitle+-%3E+in%3Atitle))
  - 0.8.2@nixos-26.05
  - 0.8.3@nixos-unstable
- `postgresql19Packages.pgvector` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql19Packages.pgvector+in%3Atitle+-%3E+in%3Atitle))
  - 0.8.3@nixos-unstable

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/547547
