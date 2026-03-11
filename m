From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Misskey lacks proper authorization checks and input validation
Date: Wed, 11 Mar 2026 12:23:13 +0000
Message-ID: <498849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498849
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-28431](https://nvd.nist.gov/vuln/detail/CVE-2026-28431)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0615)
- affected package maintainers: cc @feathecutie, @wegank, @Prince213, @phanirithvij, @ethancedwards8, @eljamm

## Description

Misskey is an open source, federated social media platform. All Misskey servers running versions 8.45.0 and later, but prior to 2026.3.1, contain a vulnerability that allows bad actors access to data that they ordinarily wouldn't be able to access due to insufficient permission checks and proper input validation. This vulnerability occurs regardless of whether federation is enabled or not. This vulnerability could lead to a significant data breach. This vulnerability is fixed in 2026.3.1.

Affected packages
- `misskey` (2025.7.0@nixos-25.11, 2025.12.2@nixos-unstable)

## Additional comment
```
https://github.com/misskey-dev/misskey/security/advisories/GHSA-r33c-qg3g-v9cr
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/498849
