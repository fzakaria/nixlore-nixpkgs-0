From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Deluge 2.1.0 through 2.2.0 Stored XSS via Web UI Status Tab Tracker Status
Date: Tue, 08 Dec 2026 14:15:19 +0000
Message-ID: <599333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599333
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3851)

## [CVE-2026-144676](https://tracker.security.nixos.org/suggestions/by-id/85204) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144676))

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:P/VC:L/VI:L/VA:N/SC:L/SI:L/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): Low (L)
- Subsequent System Impact Integrity (SI): Low (L)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
- Modified Vulnerable System Impact Availability (MVA): None (N)
- Modified Subsequent System Impact Confidentiality (MSC): Low (L)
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

**Deluge 2.1.0 through 2.2.0 Stored XSS via Web UI Status Tab Tracker Status**
Deluge 2.1.0 through 2.2.0 contains a stored cross-site scripting vulnerability that allows remote tracker operators to inject script by returning malicious tracker status messages rendered unescaped via innerHTML in StatusTab.js. Attackers can distribute a .torrent file pointing to an attacker-controlled tracker whose failure reason executes JavaScript in the victim's Web UI session to issue JSON-RPC calls to the daemon.

### References

- https://github.com/deluge-torrent/deluge/blob/deluge-2.2.0/deluge/core/torrentmanager.py#L1377-L1401 (`technical-description`)
- [VulnCheck Advisory: Deluge 2.1.0 through 2.2.0 Stored XSS via Web UI Status Tab Tracker Status](https://www.vulncheck.com/advisories/deluge-2.1.0-through-2.2.0-stored-xss-via-web-ui-status-tab-tracker-status) (`third-party-advisory`)
- https://github.com/deluge-torrent/deluge/blob/deluge-2.2.0/deluge/ui/web/js/deluge-all/details/StatusTab.js#L93-L151 (`technical-description`)

## Affected packages

- `deluged` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+deluged+in%3Atitle))
  - 2.2.0@master
  - 2.2.0@release-26.05
  - 2.2.0@release-26.11

## Affected package maintainers

@an1nf

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599333
