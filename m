From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kamailio Auth: Processing Vulnerability For Additional Authenticated User Identity Checks
Date: Thu, 09 Apr 2026 07:45:30 +0000
Message-ID: <508236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508236
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-39864](https://nvd.nist.gov/vuln/detail/CVE-2026-39864)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1034)
- affected package maintainers: cc @mawis

## Description

Kamailio is an open source implementation of a SIP Signaling Server. Prior to 6.0.5 and 5.8.7, an out-of-bounds read in the auth module of Kamailio (formerly OpenSER and SER) allows remote attackers to cause a denial of service (process crash) via a specially crafted SIP packet if a successful user authentication without a database backend is followed by additional user identity checks. This vulnerability is fixed in 6.0.5 and 5.8.7.

## References

- [https://github.com/kamailio/kamailio/security/advisories/GHSA-6m86-m342-g48m](https://github.com/kamailio/kamailio/security/advisories/GHSA-6m86-m342-g48m) (`x_refsource_CONFIRM`)

**4.4 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:H/UI:N/S:U/C:N/I:N/A:H
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): High (H)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)

Affected packages
- `kamailio` (6.0.3@nixos-25.11, 6.0.5@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/508236
