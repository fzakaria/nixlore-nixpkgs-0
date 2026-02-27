From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Caddy's improper sanitization of glob characters in file matcher may lead to bypassing security protections
Date: Fri, 27 Feb 2026 10:41:42 +0000
Message-ID: <494680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494680
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-27585](https://nvd.nist.gov/vuln/detail/CVE-2026-27585)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0354)

## Description

Caddy is an extensible server platform that uses TLS by default. Prior to version 2.11.1, the path sanitization routine in file matcher doesn't sanitize backslashes which can lead to bypassing path related security protections. It affects users with specific Caddy and environment configurations. Version 2.11.1 fixes the issue.

Affected packages
- `caddy` (2.10.2@nixos-25.11, 2.10.2@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/caddyserver/caddy/security/advisories/GHSA-4xrr-hq4w-6vf4
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/494680
