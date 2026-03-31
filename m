From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kyverno: CVE-2026-4789
Date: Tue, 31 Mar 2026 11:53:45 +0000
Message-ID: <505328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505328
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-4789](https://nvd.nist.gov/vuln/detail/CVE-2026-4789)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0887)
- affected package maintainers: cc @bryanasdev000

## Description

Kyverno, versions 1.16.0 and later, are vulnerable to SSRF due to unrestricted CEL HTTP functions.

Affected packages
- `kyverno` (1.15.2@nixos-25.11, 1.16.2@nixos-unstable)

## Additional comment
```
https://github.com/kyverno/kyverno/pull/15729
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/505328
