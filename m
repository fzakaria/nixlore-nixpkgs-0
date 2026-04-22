From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Search path without quotes in CivetWeb
Date: Wed, 22 Apr 2026 14:51:27 +0000
Message-ID: <512413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512413
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-5789](https://nvd.nist.gov/vuln/detail/CVE-2026-5789)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1210)

## Description

Vulnerability related to an unquoted search path in CivetWeb v1.16. This vulnerability allows a local attacker to execute arbitrary code with elevated privileges by placing a malicious executable in a directory that is scanned before the intended application path (C:\Program Files\CivetWeb\CivetWeb.exe --), due to the absence of quotes in the service configuration.

## References

- https://www.incibe.es/en/incibe-cert/notices/aviso/search-path-without-quotes-civetweb (`patch`)

Affected packages
- `civetweb` (1.16@nixos-25.11, 1.16@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/512413
