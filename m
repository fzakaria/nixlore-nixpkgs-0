From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: youtrack: security issues < 2026.2.17394
Date: Wed, 15 Jul 2026 07:05:54 +0000
Message-ID: <542116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542116
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2153)

## [CVE-2026-61492](https://nvd.nist.gov/vuln/detail/CVE-2026-61492)

**3.5 LOW** | CVSS:3.1/AV:N/AC:L/PR:L/UI:R/S:U/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**In JetBrains YouTrack before 2026.2.17394 stored XSS via article titles …**
In JetBrains YouTrack before 2026.2.17394 stored XSS via article titles in digest emails was possible

### References

- https://www.jetbrains.com/privacy-security/issues-fixed/

### Affected packages

- `youtrack` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+youtrack+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.13757@nixos-26.05
  - 2026.1.13757@nixos-unstable
Affected package maintainers: cc @leona-ya

## [CVE-2026-59791](https://nvd.nist.gov/vuln/detail/CVE-2026-59791)

**3.5 LOW** | CVSS:3.1/AV:N/AC:L/PR:L/UI:R/S:U/C:N/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**In JetBrains YouTrack before 2026.2.17012 cSS injection via Mermaid diagram …**
In JetBrains YouTrack before 2026.2.17012 cSS injection via Mermaid diagram rendering was possible

### References

- https://www.jetbrains.com/privacy-security/issues-fixed/

### Affected packages

- `youtrack` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+youtrack+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.13757@nixos-26.05
  - 2026.1.13757@nixos-unstable
Affected package maintainers: cc @leona-ya

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/542116
