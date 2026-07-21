From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.docling-core: security issues < 2.74.1
Date: Tue, 21 Jul 2026 10:53:36 +0000
Message-ID: <544144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544144
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2194)

## [CVE-2026-44019](https://nvd.nist.gov/vuln/detail/CVE-2026-44019)

**8.1 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:U/C:H/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Docling Core has insufficient validation of image reference URIs**
Docling Core defines core data types and transformations for the document processing application Docling. In versions 2.5.0 and above, prior to 2.74.1, docling-core could allow local file:// image references and accepted inline data: content without a decoded-size limit. In applications that accept untrusted image references, this may allow access to local files readable by the process or excessive memory use from large inline payloads. This issue has been fixed in version 2.74.1.

### References

- [https://github.com/docling-project/docling-core/security/advisories/GHSA-j5xp-7m2f-49jv](https://github.com/docling-project/docling-core/security/advisories/GHSA-j5xp-7m2f-49jv) (`x_refsource_CONFIRM`)
- [https://github.com/docling-project/docling-core/releases/tag/v2.74.1](https://github.com/docling-project/docling-core/releases/tag/v2.74.1) (`x_refsource_MISC`)

### Affected packages

- `python313Packages.docling-core` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.docling-core+in%3Atitle+-%3E+in%3Atitle))
  - 2.73.0@nixos-26.05
  - 2.73.0@nixos-unstable
- `python314Packages.docling-core` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.docling-core+in%3Atitle+-%3E+in%3Atitle))
  - 2.73.0@nixos-26.05
  - 2.73.0@nixos-unstable
- `pkgsRocm.python3Packages.docling-core` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.python3Packages.docling-core+in%3Atitle+-%3E+in%3Atitle))
  - 2.73.0@nixos-26.05
  - 2.73.0@nixos-unstable

## [CVE-2026-44023](https://nvd.nist.gov/vuln/detail/CVE-2026-44023)

**8.6 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:L/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): Low (L)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): Low (L)

**Docling Core has unsafe remote filename resolution**
Docling Core defines core data types and transformations for the document processing application Docling. In versions 1.5.0 and above, prior to 2.74.1, docling-core did not sufficiently restrict remote request destinations and could resolve a server-provided Content-Disposition to a local path in an unsafe manner. In applications that accept untrusted URLs, this could allow SSRF attacks targeting local files outside the user-defined cache directory. This issue has been fixed in version 2.74.1.

### References

- [https://github.com/docling-project/docling-core/security/advisories/GHSA-jmmv-h3mp-59v8](https://github.com/docling-project/docling-core/security/advisories/GHSA-jmmv-h3mp-59v8) (`x_refsource_CONFIRM`)
- [https://github.com/docling-project/docling-core/releases/tag/v2.74.1](https://github.com/docling-project/docling-core/releases/tag/v2.74.1) (`x_refsource_MISC`)

### Affected packages

- `python313Packages.docling-core` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.docling-core+in%3Atitle+-%3E+in%3Atitle))
  - 2.73.0@nixos-26.05
  - 2.73.0@nixos-unstable
- `python314Packages.docling-core` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.docling-core+in%3Atitle+-%3E+in%3Atitle))
  - 2.73.0@nixos-26.05
  - 2.73.0@nixos-unstable
- `pkgsRocm.python3Packages.docling-core` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.python3Packages.docling-core+in%3Atitle+-%3E+in%3Atitle))
  - 2.73.0@nixos-26.05
  - 2.73.0@nixos-unstable

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/544144
