From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: HTTP signature verification can be bypassed
Date: Wed, 11 Mar 2026 12:22:08 +0000
Message-ID: <498837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498837
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-28432](https://nvd.nist.gov/vuln/detail/CVE-2026-28432)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0604)
- affected package maintainers: cc @feathecutie, @wegank, @Prince213, @OPNA2608, @fricklerhandwerk, @ethancedwards8, @eljamm

## Description

Misskey is an open source, federated social media platform. All Misskey servers prior to 2026.3.1 contain a vulnerability that allows bypassing HTTP signature verification. Although this is a vulnerability related to federation, it affects all servers regardless of whether federation is enabled or disabled. This vulnerability is fixed in 2026.3.1.

Affected packages
- `misskey` (2025.7.0@nixos-25.11, 2025.12.2@nixos-unstable)

## Additional comment
```
https://github.com/misskey-dev/misskey/security/advisories/GHSA-grwc-c762-gcvp
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/498837
