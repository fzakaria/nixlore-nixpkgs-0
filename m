From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Metabase: Arbitrary Code Execution via Database Connection Detail Bypass
Date: Fri, 10 Jul 2026 12:42:35 +0000
Message-ID: <540322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540322
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2136)

## [CVE-2026-59826](https://nvd.nist.gov/vuln/detail/CVE-2026-59826)

**9.1 CRITICAL** | CVSS:3.1/AV:N/AC:L/PR:H/UI:N/S:C/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): High (H)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): High (H)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Metabase: Arbitrary Code Execution via Database Connection Detail Bypass**
Metabase is an open-source business intelligence and embedded analytics tool. From 1.55.0 until 1.58.15.1, 1.59.12, 1.60.6.3, and 1.61.2, Metabase did not validate unsafe H2 connection properties on one database-creation code path, allowing an authenticated administrator to register a crafted H2 database connection and execute arbitrary Java code on the Metabase server. This issue is fixed in versions 1.58.15.1, 1.59.12, 1.60.6.3, and 1.61.2.

### References

- [https://github.com/metabase/metabase/security/advisories/GHSA-8wx2-rxp2-4x35](https://github.com/metabase/metabase/security/advisories/GHSA-8wx2-rxp2-4x35) (`x_refsource_CONFIRM`)
- [https://github.com/metabase/metabase/commit/74032e5e0a5a70dc45a6a744d37b9ba24eee8d01](https://github.com/metabase/metabase/commit/74032e5e0a5a70dc45a6a744d37b9ba24eee8d01) (`x_refsource_MISC`)
- [https://github.com/metabase/metabase/releases/tag/v0.58.15.1](https://github.com/metabase/metabase/releases/tag/v0.58.15.1) (`x_refsource_MISC`)
- [https://github.com/metabase/metabase/releases/tag/v0.59.12](https://github.com/metabase/metabase/releases/tag/v0.59.12) (`x_refsource_MISC`)
- [https://github.com/metabase/metabase/releases/tag/v0.60.6.3](https://github.com/metabase/metabase/releases/tag/v0.60.6.3) (`x_refsource_MISC`)
- [https://github.com/metabase/metabase/releases/tag/v0.61.2](https://github.com/metabase/metabase/releases/tag/v0.61.2) (`x_refsource_MISC`)

### Affected packages

- `metabase` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+metabase+in%3Atitle+-%3E+in%3Atitle))
  - 0.59.2@nixos-26.05
  - 0.59.2@nixos-unstable
Affected package maintainers: cc @mmahut, @thoughtpolice

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/540322
