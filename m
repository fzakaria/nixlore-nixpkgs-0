From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fleet vulnerable to OS command injection via crafted software package metadata in uninstall scripts
Date: Sat, 28 Mar 2026 19:09:31 +0000
Message-ID: <504468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504468
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-34387](https://nvd.nist.gov/vuln/detail/CVE-2026-34387)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0835)
- affected package maintainers: cc @LeSuisse, @asauzeau

## Description

Fleet is open source device management software. Prior to 4.81.1, a command injection vulnerability in Fleet's software installer pipeline allows an attacker to achieve arbitrary code execution as root (macOS/Linux) or SYSTEM (Windows) on managed hosts when an uninstall is triggered for a crafted software package. Version 4.81.1 patches the issue.

Affected packages
- `fleet` (4.81.0@nixos-25.11, 4.81.0@nixos-unstable)

## Additional comment
```
Advisory: https://github.com/fleetdm/fleet/security/advisories/GHSA-7rhw-5mpv-gp4h
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/504468
