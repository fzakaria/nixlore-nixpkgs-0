From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xdg-dbus-proxy has an eavesdrop filter bypass allowing message interception
Date: Wed, 08 Apr 2026 12:21:46 +0000
Message-ID: <507911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507911
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-34080](https://nvd.nist.gov/vuln/detail/CVE-2026-34080)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0991)
- affected package maintainers: cc @jtojnar

## Description

xdg-dbus-proxy is a filtering proxy for D-Bus connections. Prior to 0.1.7, a policy parser vulnerability allows bypassing eavesdrop restrictions. The proxy checks for eavesdrop=true in policy rules but fails to handle eavesdrop ='true' (with a space before the equals sign) and similar cases. Clients can intercept D-Bus messages they should not have access to. This vulnerability is fixed in 0.1.7.

## References

- [https://github.com/flatpak/xdg-dbus-proxy/security/advisories/GHSA-vjp5-hjfm-7677](https://github.com/flatpak/xdg-dbus-proxy/security/advisories/GHSA-vjp5-hjfm-7677) (`x_refsource_CONFIRM`)

Affected packages
- `xdg-dbus-proxy` (0.1.6@nixos-25.11, 0.1.6@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/507911
