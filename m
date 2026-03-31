From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: crewai: CVE-2026-2287
Date: Tue, 31 Mar 2026 11:52:53 +0000
Message-ID: <505309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505309
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-2287](https://nvd.nist.gov/vuln/detail/CVE-2026-2287)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0868)
- affected package maintainers: cc @liberodark

## Description

CrewAI does not properly check that Docker is still running during runtime, and will fall back to a sandbox setting that allows for RCE exploitation.

Affected packages
- `crewai` (0.203.1@nixos-25.11, 1.11.0@nixos-unstable)

## Additional comment
```
https://www.kb.cert.org/vuls/id/221883
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/505309
