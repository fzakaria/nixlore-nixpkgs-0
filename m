From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Authentication bypass for certain API calls
Date: Mon, 27 Apr 2026 08:36:41 +0000
Message-ID: <513918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513918
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-25660](https://nvd.nist.gov/vuln/detail/CVE-2026-25660)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1265)
- affected package maintainers: cc @felixsinger, @zebreus

## Description

CodeChecker is an analyzer tooling, defect database and viewer extension for the Clang Static Analyzer and Clang Tidy.
Authentication bypass occurs when the URL ends with Authentication with certain function calls.  This bypass allows assigning arbitrary permission to any user existing in CodeChecker.

This issue affects CodeChecker: through 6.27.3.

## References

- https://github.com/Ericsson/codechecker/security/advisories/GHSA-4v9x-cqc5-j645 (`vendor-advisory`)

Affected packages
- `codechecker` (6.24.0@nixos-25.11, 6.24.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/513918
