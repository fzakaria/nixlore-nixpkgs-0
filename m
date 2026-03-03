From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: AFFiNE: Open Redirect via Regex Bypass in redirect-proxy
Date: Tue, 03 Mar 2026 07:43:15 +0000
Message-ID: <496123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496123
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-25477](https://nvd.nist.gov/vuln/detail/CVE-2026-25477)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0500)
- affected package maintainers: cc @xiaoxiangmoe, @redyf, @ri-char

## Description

AFFiNE is an open-source, all-in-one workspace and an operating system. Prior to version 0.26.0, there is an Open Redirect vulnerability located at the /redirect-proxy endpoint. The flaw exists in the domain validation logic, where an improperly anchored Regular Expression allows an attacker to bypass the whitelist by using malicious domains that end with a trusted string. This issue has been patched in version 0.26.0.

Affected packages
- `affine` (0.25.5@nixos-25.11, 0.26.2@nixos-unstable)
- `affine-bin` (0.18.1@nixos-25.11, 0.18.1@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/toeverything/AFFiNE/security/advisories/GHSA-wx9m-v7wq-g289
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/496123
