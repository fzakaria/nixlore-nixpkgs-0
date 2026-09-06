From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libxml2: security issues < 2.15.4
Date: Sun, 06 Sep 2026 11:18:56 +0000
Message-ID: <560496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/560496
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org//issues/NIXPKGS-2026-2524)

## [CVE-2026-86137](https://nvd.nist.gov/vuln/detail/CVE-2026-86137)

**2.9 LOW** | CVSS:3.1/AV:L/AC:H/PR:N/UI:N/S:U/C:N/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**In libxml2 before 2.15.4, xmlFAParsePosCharGroup has an out-of-bounds read, aka …**
In libxml2 before 2.15.4, xmlFAParsePosCharGroup has an out-of-bounds read, aka an out-of-bounds read in the NXT macro in xmlregexp.

### References

- https://github.com/GNOME/libxml2/compare/v2.15.3...v2.15.4
- https://github.com/GNOME/libxml2/commit/76fe08d97de88bfaef2f7d5cd27f11954cc5bee2
- https://gitlab.gnome.org/GNOME/libxml2/-/work_items/1099

### Affected packages

- `libxml2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+libxml2+in%3Atitle+-%3E+in%3Atitle))
  - 2.15.3@nixos-26.05
  - 2.15.3@nixos-unstable
Affected package maintainers: cc @jtojnar

## [CVE-2026-86140](https://nvd.nist.gov/vuln/detail/CVE-2026-86140)

**8.0 HIGH** | CVSS:3.1/AV:L/AC:L/PR:N/UI:N/S:U/C:H/I:H/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): Low (L)

**In libxml2 before 2.15.4, xmlSnprintfElements in valid.c has a strcat …**
In libxml2 before 2.15.4, xmlSnprintfElements in valid.c has a strcat stack-based buffer overflow.

### References

- https://github.com/GNOME/libxml2/compare/v2.15.3...v2.15.4
- https://github.com/GNOME/libxml2/commit/d1686f91dbda141a752200419d35639fd6b38340

### Affected packages

- `libxml2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+libxml2+in%3Atitle+-%3E+in%3Atitle))
  - 2.15.3@nixos-26.05
  - 2.15.3@nixos-unstable
Affected package maintainers: cc @jtojnar

## [CVE-2026-86143](https://nvd.nist.gov/vuln/detail/CVE-2026-86143)

**6.9 MEDIUM** | CVSS:3.1/AV:L/AC:H/PR:N/UI:N/S:U/C:H/I:H/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): Low (L)

**In xmlIO in libxml2 before 2.15.4, an inconsistency in xmlOutputWriteCallback …**
In xmlIO in libxml2 before 2.15.4, an inconsistency in xmlOutputWriteCallback and xmlBufUse causes negative lengths to reach write callbacks, aka a lack of a check for integer overflow before calling writecallback. This has security relevance for many types of uses of that length value within a callback.

### References

- https://github.com/GNOME/libxml2/compare/v2.15.3...v2.15.4
- https://github.com/GNOME/libxml2/commit/90f293ba74d28b1d570920382e707586f68ebf35
- https://gitlab.gnome.org/GNOME/libxml2/-/work_items/1111

### Affected packages

- `libxml2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+libxml2+in%3Atitle+-%3E+in%3Atitle))
  - 2.15.3@nixos-26.05
  - 2.15.3@nixos-unstable
Affected package maintainers: cc @jtojnar

## [CVE-2026-86142](https://nvd.nist.gov/vuln/detail/CVE-2026-86142)

**6.9 MEDIUM** | CVSS:3.1/AV:L/AC:H/PR:N/UI:N/S:U/C:H/I:H/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): Low (L)

**In libxml2 before 2.15.4, there is a heap-based buffer overflow …**
In libxml2 before 2.15.4, there is a heap-based buffer overflow in xmlXPtrEvalXPtrPart because of xmlXPtrEval xpointer length saturation.

### References

- https://github.com/GNOME/libxml2/compare/v2.15.3...v2.15.4
- https://github.com/GNOME/libxml2/commit/6b3a736c0edc74ceec3d82f5252499d7911b3a58
- https://gitlab.gnome.org/GNOME/libxml2/-/work_items/1113

### Affected packages

- `libxml2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+libxml2+in%3Atitle+-%3E+in%3Atitle))
  - 2.15.3@nixos-26.05
  - 2.15.3@nixos-unstable
Affected package maintainers: cc @jtojnar

## [CVE-2026-86138](https://nvd.nist.gov/vuln/detail/CVE-2026-86138)

**6.9 MEDIUM** | CVSS:3.1/AV:L/AC:H/PR:N/UI:N/S:U/C:H/I:H/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): Low (L)

**In libxml2 before 2.15.4, xmlDictAddQString in dict.c has an integer …**
In libxml2 before 2.15.4, xmlDictAddQString in dict.c has an integer overflow and resultant heap-based buffer overflow.

### References

- https://github.com/GNOME/libxml2/compare/v2.15.3...v2.15.4
- https://github.com/GNOME/libxml2/commit/a4cba4b5b5a8c42e155ed42d2d2a44955465a2e4

### Affected packages

- `libxml2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+libxml2+in%3Atitle+-%3E+in%3Atitle))
  - 2.15.3@nixos-26.05
  - 2.15.3@nixos-unstable
Affected package maintainers: cc @jtojnar

## [CVE-2026-86144](https://nvd.nist.gov/vuln/detail/CVE-2026-86144)

**5.6 MEDIUM** | CVSS:3.1/AV:L/AC:H/PR:N/UI:N/S:C/C:L/I:L/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): Low (L)

**In xinclude in libxml2 before 2.15.4, xmlXIncludeProcess and xmlXIncludeProcessTree do …**
In xinclude in libxml2 before 2.15.4, xmlXIncludeProcess and xmlXIncludeProcessTree do not propagate parseFlags. This has security relevance for, for example, the XML_PARSE_NONET flag, if (without it) a custom resource loader accesses the internet and triggers XML external entity injection, SSRF, or a denial of service (e.g., for an attacker-controlled internet resource that is intentionally slow).

### References

- https://github.com/GNOME/libxml2/compare/v2.15.3...v2.15.4
- https://github.com/GNOME/libxml2/commit/b63cd517afecb76582dd9488c55e54ceaf50de61

### Affected packages

- `libxml2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+libxml2+in%3Atitle+-%3E+in%3Atitle))
  - 2.15.3@nixos-26.05
  - 2.15.3@nixos-unstable
Affected package maintainers: cc @jtojnar

## [CVE-2026-86139](https://nvd.nist.gov/vuln/detail/CVE-2026-86139)

**6.9 MEDIUM** | CVSS:3.1/AV:L/AC:H/PR:N/UI:N/S:U/C:H/I:H/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): Low (L)

**In libxml2 before 2.15.4, xmlURIEscapeStr in uri.c has an integer …**
In libxml2 before 2.15.4, xmlURIEscapeStr in uri.c has an integer overflow.

### References

- https://github.com/GNOME/libxml2/compare/v2.15.3...v2.15.4
- https://github.com/GNOME/libxml2/commit/8edbbdb09f24d26a2f900141fddc2b9d014f53b0

### Affected packages

- `libxml2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+libxml2+in%3Atitle+-%3E+in%3Atitle))
  - 2.15.3@nixos-26.05
  - 2.15.3@nixos-unstable
Affected package maintainers: cc @jtojnar

## [CVE-2026-86141](https://nvd.nist.gov/vuln/detail/CVE-2026-86141)

**2.9 LOW** | CVSS:3.1/AV:L/AC:H/PR:N/UI:N/S:U/C:N/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**xmlregexp in libxml2 before 2.15.4 has a NULL pointer dereference …**
xmlregexp in libxml2 before 2.15.4 has a NULL pointer dereference in xmlRegNewParserCtxt after a strdup failure, i.e., it does not calculate a string length after NULL checking.

### References

- https://github.com/GNOME/libxml2/compare/v2.15.3...v2.15.4
- https://github.com/GNOME/libxml2/commit/e89a8aae4c9b40cdafcf66b3f9e57c62db37bb55
- https://gitlab.gnome.org/GNOME/libxml2/-/work_items/1107

### Affected packages

- `libxml2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+libxml2+in%3Atitle+-%3E+in%3Atitle))
  - 2.15.3@nixos-26.05
  - 2.15.3@nixos-unstable
Affected package maintainers: cc @jtojnar

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/560496
