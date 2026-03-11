From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Misskey lacks resource ownership validation
Date: Wed, 11 Mar 2026 12:22:57 +0000
Message-ID: <498847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498847
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-28433](https://nvd.nist.gov/vuln/detail/CVE-2026-28433)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0614)
- affected package maintainers: cc @feathecutie, @wegank, @Prince213, @phanirithvij, @ethancedwards8, @eljamm

## Description

Misskey is an open source, federated social media platform. All Misskey servers running versions 10.93.0 and later, but prior to 2026.3.1, contain a vulnerability that allows importing other users' data due to lack of ownership validation. The impact of this vulnerability is estimated to be relatively low, as bad actors would require the ID corresponding to the target file for import. This vulnerability is fixed in 2026.3.1.

Affected packages
- `misskey` (2025.7.0@nixos-25.11, 2025.12.2@nixos-unstable)

## Additional comment
```
https://github.com/misskey-dev/misskey/security/advisories/GHSA-g6hj-33h7-6fq8
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/498847
