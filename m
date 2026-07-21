From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Excon: redact additional sensitive/risky headers when following redirects
Date: Tue, 21 Jul 2026 11:29:03 +0000
Message-ID: <544185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544185
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2228)

## [CVE-2026-54171](https://nvd.nist.gov/vuln/detail/CVE-2026-54171)

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:U/C:H/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Excon: redact additional sensitive/risky headers when following redirects**
Excon is usable, fast, simple HTTP 1.1 for Ruby. Prior to 1.5.0, Excon's RedirectFollower middleware failed to strip additional sensitive headers when following redirects and did not provide a custom list of headers to strip. This could cause inadvertent leakage of sensitive data when the initial request includes header information that is not intended for the new target. This issue is fixed in version 1.5.0.

### References

- [https://github.com/excon/excon/security/advisories/GHSA-48rx-c7pg-q66r](https://github.com/excon/excon/security/advisories/GHSA-48rx-c7pg-q66r) (`x_refsource_CONFIRM`)
- [https://github.com/excon/excon/pull/901](https://github.com/excon/excon/pull/901) (`x_refsource_MISC`)
- [https://github.com/excon/excon/commit/ea89a35308a12f4b791b6c50f2cbd33f94889fa3](https://github.com/excon/excon/commit/ea89a35308a12f4b791b6c50f2cbd33f94889fa3) (`x_refsource_MISC`)

### Affected packages

- `rubyPackages.excon` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rubyPackages.excon+in%3Atitle+-%3E+in%3Atitle))
  - 1.3.1@nixos-26.05
  - 1.3.1@nixos-unstable
- `rubyPackages_3_3.excon` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rubyPackages_3_3.excon+in%3Atitle+-%3E+in%3Atitle))
  - 1.3.1@nixos-26.05
  - 1.3.1@nixos-unstable
- `rubyPackages_3_4.excon` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rubyPackages_3_4.excon+in%3Atitle+-%3E+in%3Atitle))
  - 1.3.1@nixos-26.05
  - 1.3.1@nixos-unstable
- `rubyPackages_4_0.excon` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rubyPackages_4_0.excon+in%3Atitle+-%3E+in%3Atitle))
  - 1.3.1@nixos-26.05
  - 1.3.1@nixos-unstable

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/544185
