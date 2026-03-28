From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fleet's team maintainer can transfer hosts from any team via missing source team authorization
Date: Sat, 28 Mar 2026 19:09:25 +0000
Message-ID: <504465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504465
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-29180](https://nvd.nist.gov/vuln/detail/CVE-2026-29180)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0832)
- affected package maintainers: cc @LeSuisse, @asauzeau

## Description

Fleet is open source device management software. Prior to 4.81.1, a broken access control vulnerability in Fleet's host transfer API allows a team maintainer to transfer hosts from any team into their own team, bypassing team isolation boundaries. Once transferred, the attacker gains full control over the stolen hosts, including the ability to execute scripts with root privileges. Version 4.81.1 patches the issue.

Affected packages
- `fleet` (4.81.0@nixos-25.11, 4.81.0@nixos-unstable)

## Additional comment
```
Advisory: https://github.com/fleetdm/fleet/security/advisories/GHSA-m2h6-4xpq-qw3m
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/504465
