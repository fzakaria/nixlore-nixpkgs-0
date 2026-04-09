From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Zammad is missing authorization in ticket create endpoint
Date: Thu, 09 Apr 2026 07:45:24 +0000
Message-ID: <508233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508233
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-34722](https://nvd.nist.gov/vuln/detail/CVE-2026-34722)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1031)
- affected package maintainers: cc @NetaliDev, @Radvendii

## Description

Zammad is a web based open source helpdesk/customer support system. Prior to 7.0.1 and 6.5.4, the used endpoint for ticket creation was missing authorization if the related parameter for adding links is used. This vulnerability is fixed in 7.0.1 and 6.5.4.

## References

- [https://github.com/zammad/zammad/security/advisories/GHSA-28m3-wwgv-ppw8](https://github.com/zammad/zammad/security/advisories/GHSA-28m3-wwgv-ppw8) (`x_refsource_CONFIRM`)

Affected packages
- `zammad` (6.5.2@nixos-25.11, 7.0.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/508233
