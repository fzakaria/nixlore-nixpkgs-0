From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mediamtx: security issues < 1.22.0
Date: Tue, 08 Dec 2026 16:01:28 +0000
Message-ID: <599436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599436
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3907)

## [CVE-2026-145670](https://tracker.security.nixos.org/suggestions/by-id/86422) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-145670))

**5.1 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:H/UI:N/VC:L/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): High (H)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): High (H)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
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

**MediaMTX 0.23.0 before 1.21.4 Credential Disclosure via Control API Configuration Responses**
MediaMTX 0.23.0 before 1.21.4 contains a credential disclosure vulnerability that allows callers with Control API access to read stored secrets through configuration responses. Attackers can retrieve hlsCDNSecret, WebRTC ICE credentials, SRT passphrases, WHEP/WHIP bearer tokens and URL-embedded credentials to access HLS streams or external services.

### References

- https://github.com/bluenviron/mediamtx/pull/6482 (`issue-tracking`, `patch`)
- https://github.com/bluenviron/mediamtx/pull/6483 (`issue-tracking`, `patch`)
- https://github.com/bluenviron/mediamtx/pull/6484 (`issue-tracking`, `patch`)
- [MediaMTX v1.21.4 Release Notes](https://github.com/bluenviron/mediamtx/releases/tag/v1.21.4) (`release-notes`)
- https://github.com/bluenviron/mediamtx/blob/v1.21.3/internal/conf/redact.go (`technical-description`)
- [GitHub Security Advisory (GHSA-wfrm-qvx9-vhqc)](https://github.com/bluenviron/mediamtx/security/advisories/GHSA-wfrm-qvx9-vhqc) (`vendor-advisory`)
- [VulnCheck Advisory: MediaMTX 0.23.0 before 1.21.4 Credential Disclosure via Control API Configuration Responses](https://www.vulncheck.com/advisories/mediamtx-0.23.0-before-1.21.4-credential-disclosure-via-control-api-configuration-responses) (`third-party-advisory`)

## [CVE-2026-144967](https://tracker.security.nixos.org/suggestions/by-id/85731) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144967))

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

**MediaMTX before 1.22.0 Open Redirect via Percent-Encoded Tab in Trailing-Slash Redirects**
MediaMTX before 1.22.0 contains an open redirect vulnerability in the HLS, WebRTC and MoQ HTTP servers because trailingSlashLocation does not strip ASCII control characters. Unauthenticated attackers can send victims links containing a percent-encoded tab, which browsers drop, producing protocol-relative redirects to attacker-controlled sites.

### References

- https://github.com/bluenviron/mediamtx/pull/6520 (`patch`, `issue-tracking`)
- [MediaMTX v1.22.0 Release Notes](https://github.com/bluenviron/mediamtx/releases/tag/v1.22.0) (`release-notes`)
- https://github.com/bluenviron/mediamtx/commit/ef238fc14ee99b40fcc7f708619f7cf9abff80ba (`patch`)
- https://github.com/bluenviron/mediamtx/blob/v1.21.4/internal/servers/hls/http_server.go#L30-L39 (`technical-description`)
- https://github.com/bluenviron/mediamtx/blob/v1.21.4/internal/servers/hls/http_server.go#L186-L192 (`technical-description`)
- [VulnCheck Advisory: MediaMTX before 1.22.0 Open Redirect via Percent-Encoded Tab in Trailing-Slash Redirects](https://www.vulncheck.com/advisories/mediamtx-before-1.22.0-open-redirect-via-percent-encoded-tab-in-trailing-slash-redirects) (`third-party-advisory`)

## Affected packages

- `mediamtx` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+mediamtx+in%3Atitle))
  - 1.21.1@master
  - 1.18.2@release-26.05
  - 1.21.1@release-26.11

## Affected package maintainers

@fpletz

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599436
