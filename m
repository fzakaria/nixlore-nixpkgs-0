From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CyberChef: Prototype pollution in Series Chart operation
Date: Thu, 09 Jul 2026 09:18:02 +0000
Message-ID: <539887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539887
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2111)

## [CVE-2026-57439](https://nvd.nist.gov/vuln/detail/CVE-2026-57439)

**5.0 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:C/C:L/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Changed (C)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**CyberChef: Prototype pollution in Series Chart operation**
CyberChef is a web app for encryption, encoding, compression, and data analysis. Prior to 11.2.0, the Series Chart operation accepts __proto__ as a key while parsing user-supplied CSV, allowing prototype pollution that can be chained with operations such as Parse UDP to inject malicious JavaScript into HTML output. This issue is fixed in version 11.2.0.

### References

- [https://github.com/gchq/CyberChef/security/advisories/GHSA-fx6f-382r-j72c](https://github.com/gchq/CyberChef/security/advisories/GHSA-fx6f-382r-j72c) (`x_refsource_CONFIRM`, `exploit`)
- [https://github.com/gchq/CyberChef/issues/2568](https://github.com/gchq/CyberChef/issues/2568) (`x_refsource_MISC`)
- [https://github.com/gchq/CyberChef/pull/2569](https://github.com/gchq/CyberChef/pull/2569) (`x_refsource_MISC`)
- [https://github.com/gchq/CyberChef/commit/85db3be5d0096859b810f0e8d3e151d5dc9b948f](https://github.com/gchq/CyberChef/commit/85db3be5d0096859b810f0e8d3e151d5dc9b948f) (`x_refsource_MISC`)
- [https://github.com/gchq/CyberChef/releases/tag/v11.2.0](https://github.com/gchq/CyberChef/releases/tag/v11.2.0) (`x_refsource_MISC`)

### Affected packages

- `cyberchef` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+cyberchef+in%3Atitle+-%3E+in%3Atitle))
  - 11.0.0@nixos-26.05
  - 11.0.0@nixos-unstable
Affected package maintainers: cc @aldenparker, @sebastianblunt

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/539887
