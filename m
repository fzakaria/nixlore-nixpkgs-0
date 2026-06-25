From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.docling: security issues < 2.91.0
Date: Thu, 25 Jun 2026 09:01:04 +0000
Message-ID: <535197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535197
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1978)

## [CVE-2026-44022](https://nvd.nist.gov/vuln/detail/CVE-2026-44022)

**5.5 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:H/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Docling: Potential Path Traversal via LaTeX \includegraphics and \input Commands**
Docling simplifies document processing by parsing diverse formats and providing integrations with the generative AI ecosystem. From 2.73.0 until 2.91.0, he LaTeX backend's handling of \includegraphics, \input, and \include commands lacked path containment validation. Attackers could craft malicious LaTeX documents with path traversal sequences to read arbitrary files from the file system accessible to the process, include sensitive files in the converted document output, or potentially access configuration files, credentials, or other sensitive data This vulnerability is fixed in 2.91.0.

### References

- [https://github.com/docling-project/docling/security/advisories/GHSA-2j5p-7p5m-cvqr](https://github.com/docling-project/docling/security/advisories/GHSA-2j5p-7p5m-cvqr) (`x_refsource_CONFIRM`)
- [https://github.com/docling-project/docling/releases/tag/v2.91.0](https://github.com/docling-project/docling/releases/tag/v2.91.0) (`x_refsource_MISC`)

### Affected packages

- `python312Packages.docling-core` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python312Packages.docling-core+in%3Atitle+-%3E+in%3Atitle))
- `python313Packages.docling-core` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.docling-core+in%3Atitle+-%3E+in%3Atitle))
  - 2.73.0@nixos-26.05
  - 2.73.0@nixos-unstable
- `python314Packages.docling-core` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.docling-core+in%3Atitle+-%3E+in%3Atitle))
  - 2.73.0@nixos-26.05
  - 2.73.0@nixos-unstable

## [CVE-2026-44017](https://nvd.nist.gov/vuln/detail/CVE-2026-44017)

**7.5 HIGH** | CVSS:3.1/AV:N/AC:H/PR:N/UI:R/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Docling: Unsafe Zip Extraction in EasyOCR Model Download**
Docling simplifies document processing by parsing diverse formats and providing integrations with the generative AI ecosystem. Prior to 2.91.0, the EasyOCR model download functionality extracted ZIP archives without validating member paths, enabling Zip Slip attacks. If an attacker could compromise the model download source (via supply chain attack, DNS spoofing, or MITM), they could write arbitrary files to any location writable by the process, potentially achieving remote code execution by overwriting Python files or system binaries, persistent backdoors by modifying startup scripts or SSH keys, and data corruption or system compromise. This vulnerability is fixed in 2.91.0.

### References

- [https://github.com/docling-project/docling/security/advisories/GHSA-cjqg-rq2h-2fvj](https://github.com/docling-project/docling/security/advisories/GHSA-cjqg-rq2h-2fvj) (`x_refsource_CONFIRM`)
- [https://github.com/docling-project/docling/releases/tag/v2.91.0](https://github.com/docling-project/docling/releases/tag/v2.91.0) (`x_refsource_MISC`)

### Affected packages

- `python312Packages.docling-core` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python312Packages.docling-core+in%3Atitle+-%3E+in%3Atitle))
- `python313Packages.docling-core` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.docling-core+in%3Atitle+-%3E+in%3Atitle))
  - 2.73.0@nixos-26.05
  - 2.73.0@nixos-unstable
- `python314Packages.docling-core` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.docling-core+in%3Atitle+-%3E+in%3Atitle))
  - 2.73.0@nixos-26.05
  - 2.73.0@nixos-unstable

## [CVE-2026-44020](https://nvd.nist.gov/vuln/detail/CVE-2026-44020)

**7.5 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Docling: Unsafe XML Entity Expansion in USPTO Patent Backend**
Docling simplifies document processing by parsing diverse formats and providing integrations with the generative AI ecosystem. From 2.13.0 until 2.74.0, the USPTO patent XML parser used the standard xml.sax.parseString() without protection against XML External Entity (XXE) attacks. An attacker could craft malicious USPTO patent XML files with external entity references that could read arbitrary files from the server filesystem, perform Server-Side Request Forgery (SSRF) attacks, or cause denial of service through entity expansion (Billion Laughs attack). The vulnerability affects three USPTO patent format parsers: ICE (v4.x), Grant v2.5, and Application v1.x. This vulnerability is fixed in 2.74.0.

### References

- [https://github.com/docling-project/docling/security/advisories/GHSA-m88r-rg27-5xfg](https://github.com/docling-project/docling/security/advisories/GHSA-m88r-rg27-5xfg) (`x_refsource_CONFIRM`)

### Affected packages

- `python312Packages.docling-core` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python312Packages.docling-core+in%3Atitle+-%3E+in%3Atitle))
- `python313Packages.docling-core` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.docling-core+in%3Atitle+-%3E+in%3Atitle))
  - 2.73.0@nixos-26.05
  - 2.73.0@nixos-unstable
- `python314Packages.docling-core` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.docling-core+in%3Atitle+-%3E+in%3Atitle))
  - 2.73.0@nixos-26.05
  - 2.73.0@nixos-unstable

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/535197
