From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Zammad has incorrect access control in getting_started_controller
Date: Thu, 09 Apr 2026 07:45:29 +0000
Message-ID: <508235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508235
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-34723](https://nvd.nist.gov/vuln/detail/CVE-2026-34723)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1033)
- affected package maintainers: cc @NetaliDev, @Radvendii

## Description

Zammad is a web based open source helpdesk/customer support system. Prior to 7.0.1 and 6.5.4, unauthenticated remote attackers were able to access the getting started endpoint to get access to sensitive internal entity data, even after the system setup was completed. This vulnerability is fixed in 7.0.1 and 6.5.4.

## References

- [https://github.com/zammad/zammad/security/advisories/GHSA-hcm9-ch62-5727](https://github.com/zammad/zammad/security/advisories/GHSA-hcm9-ch62-5727) (`x_refsource_CONFIRM`)

Affected packages
- `zammad` (6.5.2@nixos-25.11, 7.0.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/508235
