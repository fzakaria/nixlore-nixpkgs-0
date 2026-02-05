From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cluade Code has a Path Restriction Bypass via ZSH Clobber which Allows Arbitrary File Writes
Date: Thu, 05 Feb 2026 15:37:03 +0000
Message-ID: <487301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487301
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-24053](https://nvd.nist.gov/vuln/detail/CVE-2026-24053)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0120)
- affected package maintainers: cc @malob, @markus1189, @omarjatoi

## Description

Claude Code is an agentic coding tool. Prior to version 2.0.74, due to a Bash command validation flaw in parsing ZSH clobber syntax, it was possible to bypass directory restrictions and write files outside the current working directory without user permission prompts. Exploiting this required the user to use ZSH and the ability to add untrusted content into a Claude Code context window. This issue has been patched in version 2.0.74.

Affected packages
- `claude-code` (1.0.85@nixos-25.05, 2.1.20@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/anthropics/claude-code/security/advisories/GHSA-q728-gf8j-w49r
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/487301
