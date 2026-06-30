From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CSS::Minifier::XS versions before 0.14 for Perl have a memory leak when the entire document is minified away
Date: Tue, 30 Jun 2026 11:09:45 +0000
Message-ID: <537006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537006
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2028)

## [CVE-2026-13593](https://nvd.nist.gov/vuln/detail/CVE-2026-13593)

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:L/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**CSS::Minifier::XS versions before 0.14 for Perl have a memory leak when the entire document is minified away**
CSS::Minifier::XS versions before 0.14 for Perl have a memory leak when the entire document is minified away.

The minify function has a memory leak when processing a document containing only characters to be removed, such as comments and whitespace.

### References

- https://metacpan.org/release/GTERMARS/CSS-Minifier-XS-0.14/changes (`release-notes`)
- http://www.openwall.com/lists/oss-security/2026/06/29/18

### Affected packages

- `perlPackages.CSSMinifierXS` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perlPackages.CSSMinifierXS+in%3Atitle+-%3E+in%3Atitle))
  - 0.13@nixos-26.05
  - 0.13@nixos-unstable
- `perl5Packages.CSSMinifierXS` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perl5Packages.CSSMinifierXS+in%3Atitle+-%3E+in%3Atitle))
  - 0.13@nixos-26.05
  - 0.13@nixos-unstable
- `perl538Packages.CSSMinifierXS` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perl538Packages.CSSMinifierXS+in%3Atitle+-%3E+in%3Atitle))
- `perl540Packages.CSSMinifierXS` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perl540Packages.CSSMinifierXS+in%3Atitle+-%3E+in%3Atitle))

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/537006
