From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: alerta-server has potential SQL Injection vulnerability in Query String Syntax (q=) API
Date: Wed, 01 Apr 2026 06:57:23 +0000
Message-ID: <505619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505619
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-34400](https://nvd.nist.gov/vuln/detail/CVE-2026-34400)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0934)

## Description

Alerta is a monitoring tool. Prior to version 9.1.0, the Query string search API (q=) was vulnerable to SQL injection via the Postgres query parser, which built WHERE clauses by interpolating user-supplied search terms directly into SQL strings via f-strings. This issue has been patched in version 9.1.0.

Affected packages
- `alerta-server` (9.0.1@nixos-25.11, 9.0.1@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/alerta/alerta/security/advisories/GHSA-8prr-286p-4w7j
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/505619
