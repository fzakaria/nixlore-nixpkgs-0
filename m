From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vaultwarden: 2FA Bypass on Protected Actions due to Faulty Rate Limit Enforcement
Date: Thu, 05 Mar 2026 10:56:35 +0000
Message-ID: <496848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496848
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-27801](https://nvd.nist.gov/vuln/detail/CVE-2026-27801)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0515)

## Description

Vaultwarden is an unofficial Bitwarden compatible server written in Rust, formerly known as bitwarden_rs. Vaultwarden versions 1.34.3 and prior are susceptible to a 2FA bypass when performing protected actions. An attacker who gains authenticated access to a user’s account can exploit this bypass to perform protected actions such as accessing the user’s API key or deleting the user’s vault and organisations the user is an admin/owner of . This issue has been patched in version 1.35.0.

Affected packages
- `vaultwarden` (1.35.4@nixos-25.11, 1.35.4@nixos-unstable)
- `vaultwarden-mysql` (1.35.4@nixos-25.11, 1.35.4@nixos-unstable)
- `vaultwarden-sqlite` (1.35.4@nixos-25.11, 1.35.4@nixos-unstable)
- `vaultwarden-postgresql` (1.35.4@nixos-25.11, 1.35.4@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/dani-garcia/vaultwarden/security/advisories/GHSA-v6pg-v89r-w8wr
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/496848
