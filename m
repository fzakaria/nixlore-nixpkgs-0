From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Open5GS WebUI through 2.8.0 Privilege Escalation via /api/db/Account
Date: Fri, 27 Nov 2026 14:01:32 +0000
Message-ID: <594182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/594182
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3717)

## [CVE-2026-135691](https://tracker.security.nixos.org/suggestions/by-id/78719) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-135691))

**8.7 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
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

**Open5GS WebUI through 2.8.0 Privilege Escalation via /api/db/Account**
Open5GS WebUI through 2.8.0 contains an incorrect authorization vulnerability in webui/server/routes/db.js that allows authenticated user-role accounts to modify the Account model. Attackers can send PATCH /api/db/Account/<username> setting roles to admin, overwrite password hashes, delete accounts, and read hashes to gain full administrative control.

### References

- [Pull Request #5034](https://github.com/open5gs/open5gs/pull/5034) (`patch`, `issue-tracking`)
- [Patch Commit](https://github.com/open5gs/open5gs/commit/fe001033625a74cd23e8d78d234f8b76c8697c70) (`patch`)
- https://github.com/open5gs/open5gs (`product`)
- https://github.com/open5gs/open5gs/commit/78cb3cb004d798f226ead87f3600a31387c36975 (`patch`)
- https://github.com/open5gs/open5gs/blob/v2.8.0/webui/server/routes/db.js#L19-L24 (`technical-description`)
- [VulnCheck Advisory: Open5GS WebUI through 2.8.0 Privilege Escalation via /api/db/Account](https://www.vulncheck.com/advisories/open5gs-webui-through-2.8.0-privilege-escalation-via-api-db-account) (`third-party-advisory`)

## Affected packages

- `open5gs-webui` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+open5gs-webui+in%3Atitle))
  - 2.8.0@master
  - 2.8.0@release-26.05
  - 2.8.0@release-26.11

## Affected package maintainers

@xddxdd, @Bot-wxt1221

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/594182
