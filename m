From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Windmill: SUPERADMIN_SECRET (rarely used) can be accessed publicly
Date: Sat, 07 Mar 2026 15:47:54 +0000
Message-ID: <497603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497603
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-29059](https://nvd.nist.gov/vuln/detail/CVE-2026-29059)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0541)
- affected package maintainers: cc @happysalada, @dit7ya

## Description

Windmill is an open-source developer platform for internal code: APIs, background jobs, workflows and UIs. Prior to version 1.603.3, an unauthenticated path traversal vulnerability exists in Windmill's get_log_file endpoint "(/api/w/{workspace}/jobs_u/get_log_file/{filename})". The filename parameter is concatenated into a file path without sanitization, allowing an attacker to read arbitrary files on the server using ../ sequences. This issue has been patched in version 1.603.3.

Affected packages
- `windmill` (1.549.1@nixos-25.11, 1.601.1@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/497603
