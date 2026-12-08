From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Synapse through 1.166.0 Open Redirect via Registration requestToken next_link
Date: Tue, 08 Dec 2026 16:05:15 +0000
Message-ID: <599454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599454
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3922)

## [CVE-2026-145806](https://tracker.security.nixos.org/suggestions/by-id/86456) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-145806))

**2.3 LOW** | CVSS:4.0/AV:N/AC:H/AT:P/PR:N/UI:P/VC:N/VI:L/VA:N/SC:N/SI:L/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): Low (L)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
- Modified Vulnerable System Impact Availability (MVA): None (N)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
- Modified Subsequent System Impact Integrity (MSI): Low (L)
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

**Synapse through 1.166.0 Open Redirect via Registration requestToken next_link**
Synapse through 1.166.0 contains an open redirect vulnerability that allows unauthenticated attackers to bypass next_link_domain_whitelist by supplying unvalidated next_link values to registration requestToken endpoints. Attackers can request a registration token for a victim's email, causing a genuine verification email whose link redirects the victim to an attacker-controlled site.

### References

- https://github.com/element-hq/synapse/blob/v1.166.0/synapse/rest/client/account.py#L821-L857 (`technical-description`)
- https://github.com/element-hq/synapse/blob/v1.166.0/synapse/rest/client/register.py#L107-L180 (`technical-description`)
- https://github.com/element-hq/synapse/blob/v1.166.0/synapse/rest/client/register.py#L310-L328 (`technical-description`)
- [VulnCheck Advisory: Synapse through 1.166.0 Open Redirect via Registration requestToken next_link](https://www.vulncheck.com/advisories/synapse-through-1.166.0-open-redirect-via-registration-requesttoken-next-link) (`third-party-advisory`)

## Affected packages

- `matrix-synapse` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+matrix-synapse+in%3Atitle))
  - 1.165.0@master
  - 1.165.0@release-26.05
  - 1.165.0@release-26.11

## Affected package maintainers

@Ma27, @transcaffeine, @skowalak, @NickCao, @teutat3s, @sumnerevans

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599454
