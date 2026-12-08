From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CommaFeed before 7.5.0 HTML Injection via Username in Password Recovery Email
Date: Tue, 08 Dec 2026 15:50:12 +0000
Message-ID: <599393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599393
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3875)

## [CVE-2026-144954](https://tracker.security.nixos.org/suggestions/by-id/85433) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144954))

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:P/VC:N/VI:L/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
- Modified Vulnerable System Impact Availability (MVA): None (N)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
- Modified Subsequent System Impact Integrity (MSI): Negligible (N)
- Modified Subsequent System Impact Availability (MSA): Negligible (N)
- Safety (S): Not Defined (X)
- Automatable (AU): Not Defined (X)
- Recovery (R): Not Defined (X)
- Value Density (V): Not Defined (X)
- Vulnerability Response Effort (RE): Not Defined (X)
- Provider Urgency (U): Not Defined (X)
- Confidentiality Req. (CR): Not Defined (X)
- Integrity Req. (IR): Not Defined (X)
- Availability Req. (AR): Not Defined (X)
- Exploit Maturity (E): Not Defined (X)

**CommaFeed before 7.5.0 HTML Injection via Username in Password Recovery Email**
CommaFeed before 7.5.0 contains an HTML injection vulnerability in UserREST.buildEmailContent that allows unauthenticated attackers to inject markup by registering usernames containing HTML. Attackers can register using a victim's unverified email, then call POST /rest/user/passwordReset to send genuine recovery emails containing spoofed phishing content.

### References

- [CommaFeed 7.5.0 Release Notes](https://github.com/Athou/commafeed/releases/tag/7.5.0) (`release-notes`)
- [GitHub Security Advisory (GHSA-h9hh-6jmc-mvr9)](https://github.com/Athou/commafeed/security/advisories/GHSA-h9hh-6jmc-mvr9) (`vendor-advisory`)
- https://github.com/Athou/commafeed/commit/ddff408afe45cf0eccc01d098f80aa56e20ad939 (`patch`)
- [VulnCheck Advisory: CommaFeed before 7.5.0 HTML Injection via Username in Password Recovery Email](https://www.vulncheck.com/advisories/commafeed-before-7.5.0-html-injection-via-username-in-password-recovery-email) (`third-party-advisory`)
- https://github.com/Athou/commafeed/blob/7.4.1/commafeed-server/src/main/java/com/commafeed/frontend/resource/UserREST.java#L415-L419 (`technical-description`)

## Affected packages

- `commafeed` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+commafeed+in%3Atitle))
  - 7.4.1@master
  - 7.1.0@release-26.05
  - 7.4.1@release-26.11

## Affected package maintainers

@svrana

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599393
