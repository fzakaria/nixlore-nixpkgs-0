From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Heap buffer overflow in libvpx
Date: Tue, 17 Feb 2026 21:04:22 +0000
Message-ID: <491502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491502
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-2447](https://nvd.nist.gov/vuln/detail/CVE-2026-2447)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0268)

## Description

Heap buffer overflow in libvpx. This vulnerability affects Firefox < 147.0.4, Firefox ESR < 140.7.1, Firefox ESR < 115.32.1, Thunderbird < 140.7.2, and Thunderbird < 147.0.2.

Affected packages
- `firefox-unwrapped` (147.0.3@nixos-25.11, 147.0.3@nixos-unstable)
- `firefox-esr-unwrapped` (140.7.0esr@nixos-25.11, 140.7.0esr@nixos-unstable)
- `thunderbird-unwrapped` (147.0.1@nixos-25.11, 147.0.1@nixos-unstable)
- `firefox-esr-140-unwrapped` (140.7.0esr@nixos-25.11, 140.7.0esr@nixos-unstable)
- `thunderbird-140-unwrapped` (140.7.0esr@nixos-25.11, 140.7.0esr@nixos-unstable)
- `thunderbird-esr-unwrapped` (140.7.0esr@nixos-25.11, 140.7.0esr@nixos-unstable)
- `thunderbird-latest-unwrapped` (147.0.1@nixos-25.11, 147.0.1@nixos-unstable)
- `thunderbirdPackages.thunderbird` (147.0.1@nixos-25.11, 147.0.1@nixos-unstable)
- `thunderbirdPackages.thunderbird-140` (140.7.0esr@nixos-25.11, 140.7.0esr@nixos-unstable)
- `thunderbirdPackages.thunderbird-esr` (140.7.0esr@nixos-25.11, 140.7.0esr@nixos-unstable)
- `thunderbirdPackages.thunderbird-latest` (147.0.1@nixos-25.11, 147.0.1@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/advisories/GHSA-c99q-x737-hc5j
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/491502
