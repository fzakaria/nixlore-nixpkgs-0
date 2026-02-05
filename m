From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: n8n is Vulnerable to OS Command Injection in Git Node
Date: Thu, 05 Feb 2026 15:22:48 +0000
Message-ID: <487293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487293
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-25053](https://nvd.nist.gov/vuln/detail/CVE-2026-25053)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0115)
- affected package maintainers: cc @gepbird

## Description

n8n is an open source workflow automation platform. Prior to versions 1.123.10 and 2.5.0, vulnerabilities in the Git node allowed authenticated users with permission to create or modify workflows to execute arbitrary system commands or read arbitrary files on the n8n host. This issue has been patched in versions 1.123.10 and 2.5.0.

Affected packages
- `n8n` (1.123.11@nixos-25.11, 2.4.6@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/n8n-io/n8n/security/advisories/GHSA-9g95-qf3f-ggrw
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/487293
