From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fleet vulnerable to SQL injection in MDM bootstrap package by authenticated team or global admin
Date: Sat, 28 Mar 2026 19:09:21 +0000
Message-ID: <504463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504463
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-34386](https://nvd.nist.gov/vuln/detail/CVE-2026-34386)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0830)
- affected package maintainers: cc @LeSuisse, @asauzeau

## Description

Fleet is open source device management software. Prior to 4.81.0, a SQL injection vulnerability in Fleet's MDM bootstrap package configuration allows an authenticated user with Team Admin or Global Admin privileges to modify arbitrary team configurations, exfiltrate sensitive data from the Fleet database, and inject arbitrary content into team configs via direct API calls. Version 4.81.0 patches the issue.

Affected packages
- `fleet` (4.81.0@nixos-25.11, 4.81.0@nixos-unstable)

## Additional comment
```
Advisory: https://github.com/fleetdm/fleet/security/advisories/GHSA-9p23-p2m4-2r4m
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/504463
