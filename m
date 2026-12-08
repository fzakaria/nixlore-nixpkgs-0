From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Homebox 0.22.0-rc.2 through 0.27.1 Account Takeover via OIDC Login
Date: Tue, 08 Dec 2026 15:50:45 +0000
Message-ID: <599395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599395
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3877)

## [CVE-2026-144598](https://tracker.security.nixos.org/suggestions/by-id/85446) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144598))

**9.2 CRITICAL** | CVSS:4.0/AV:N/AC:H/AT:P/PR:N/UI:N/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
- Modified Vulnerable System Impact Availability (MVA): High (H)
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

**Homebox 0.22.0-rc.2 through 0.27.1 Account Takeover via OIDC Login**
Homebox 0.22.0-rc.2 through 0.27.1 contains an authentication bypass vulnerability in UserService.LoginOIDC that allows attackers to take over existing accounts by matching unverified OIDC email addresses. Attackers can self-register at the configured identity provider with a victim's email to log in as that user, including superusers, and rebind the account to their OIDC identity.

### References

- https://github.com/sysadminsmedia/homebox/blob/v0.27.1/backend/internal/sys/config/conf.go#L209 (`technical-description`)
- https://github.com/sysadminsmedia/homebox/blob/v0.27.1/backend/app/api/providers/oidc.go#L215-L224 (`technical-description`)
- [VulnCheck Advisory: Homebox 0.22.0-rc.2 through 0.27.1 Account Takeover via OIDC Login](https://www.vulncheck.com/advisories/homebox-0.22.0-rc.2-through-0.27.1-account-takeover-via-oidc-login) (`third-party-advisory`)
- https://github.com/sysadminsmedia/homebox/blob/v0.27.1/backend/internal/core/services/service_user.go#L480-L510 (`technical-description`)

## Affected packages

- `homebox` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+homebox+in%3Atitle))
  - 0.27.1@master
  - 0.27.1@release-26.05
  - 0.27.1@release-26.11

## Affected package maintainers

@PatrickDaG, @tebriel

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599395
