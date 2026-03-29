From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fleet's Apple MDM profile delivery has second-order SQL injection that can compromise the database
Date: Sun, 29 Mar 2026 08:51:43 +0000
Message-ID: <504638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504638
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-34385](https://nvd.nist.gov/vuln/detail/CVE-2026-34385)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0837)
- affected package maintainers: cc @LeSuisse, @asauzeau

## Description

Fleet is open source device management software. Prior to 4.81.0, a second-order SQL injection vulnerability in Fleet's Apple MDM profile delivery pipeline could allow an attacker with a valid MDM enrollment certificate to exfiltrate or modify the contents of the Fleet database, including user credentials, API tokens, and device enrollment secrets. Version 4.81.0 patches the issue.

Affected packages
- `fleet` (4.81.0@nixos-25.11, 4.81.0@nixos-unstable)

## Additional comment
```
Advisory: https://github.com/fleetdm/fleet/security/advisories/GHSA-v895-833r-8c45
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/504638
