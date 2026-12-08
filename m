From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing per-server scoping in Mattermost Desktop pre-auth/basic-auth modal allows cross-server denial of service
Date: Tue, 08 Dec 2026 14:05:57 +0000
Message-ID: <599293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599293
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3817)

## [CVE-2026-118985](https://tracker.security.nixos.org/suggestions/by-id/83519) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-118985))

**3.1 LOW** | CVSS:3.1/AV:N/AC:H/PR:N/UI:R/S:U/C:N/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**Missing per-server scoping in Mattermost Desktop pre-auth/basic-auth modal allows cross-server denial of service**
Mattermost Desktop App versions <=6.3 6.4.2.0 fail to scope the pre-auth and basic-auth challenge modals to the triggering server's own view or limit how often they reopen after rejection, which allows a connected server to repeatedly block interaction with the entire Mattermost Desktop window via crafted authentication-challenge responses. Mattermost Advisory ID: MMSA-2026-00800

### References

- [MMSA-2026-00800](https://mattermost.com/security-updates) (`vendor-advisory`)

## Affected packages

- `mattermost-desktop` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+mattermost-desktop+in%3Atitle))
  - 6.3.2@master
  - 6.3.0@release-26.05
  - 6.3.2@release-26.11

## Affected package maintainers

@jokogr, @yayayayaka, @liff

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599293
