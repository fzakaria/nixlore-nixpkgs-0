From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Claude Code has a Command Injection in find Command Bypasses User Approval Prompt
Date: Thu, 05 Feb 2026 16:01:03 +0000
Message-ID: <487316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487316
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-24887](https://nvd.nist.gov/vuln/detail/CVE-2026-24887)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0126)
- affected package maintainers: cc @malob, @markus1189, @omarjatoi

## Description

Claude Code is an agentic coding tool. Prior to version 2.0.72, due to an error in command parsing, it was possible to bypass the Claude Code confirmation prompt to trigger execution of untrusted commands through the find command. Reliably exploiting this required the ability to add untrusted content into a Claude Code context window. This issue has been patched in version 2.0.72.

Affected packages
- `claude-code` (1.0.85@nixos-25.05, 2.1.20@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/anthropics/claude-code/security/advisories/GHSA-qgqw-h4xq-7w8w
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/487316
