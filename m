From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Zammad improperly neutralizes of script-related HTML tags in ticket articles
Date: Thu, 09 Apr 2026 07:44:30 +0000
Message-ID: <508228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508228
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-34718](https://nvd.nist.gov/vuln/detail/CVE-2026-34718)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1026)
- affected package maintainers: cc @NetaliDev, @Radvendii

## Description

Zammad is a web based open source helpdesk/customer support system. Prior to 7.0.1 and 6.5.4, the HTML sanitizer for ticket articles was missing proper sanitization of data: ... URI schemes, resulting in storing such malicious content in the database of the Zammad instance. The Zammad GUI is rendering this content, due to applied CSP rules no harm was done by e.g., clicking such a link. This vulnerability is fixed in 7.0.1 and 6.5.4.

## References

- [https://github.com/zammad/zammad/security/advisories/GHSA-c2cf-9fc7-jhf3](https://github.com/zammad/zammad/security/advisories/GHSA-c2cf-9fc7-jhf3) (`x_refsource_CONFIRM`)

Affected packages
- `zammad` (6.5.2@nixos-25.11, 7.0.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/508228
