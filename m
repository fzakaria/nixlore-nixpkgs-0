From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xgrammar: Multi-layer nesting causes DoS
Date: Fri, 06 Mar 2026 17:56:37 +0000
Message-ID: <497289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497289
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-25048](https://nvd.nist.gov/vuln/detail/CVE-2026-25048)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0525)

## Description

xgrammar is an open-source library for efficient, flexible, and portable structured generation. Prior to version 0.1.32, the multi-level nested syntax caused a segmentation fault (core dumped). This issue has been patched in version 0.1.32.

Affected packages
- `python312Packages.xgrammar` (0.1.24@nixos-25.11)
- `python313Packages.xgrammar` (0.1.24@nixos-25.11, 0.1.31@nixos-unstable)
- `python314Packages.xgrammar` (0.1.31@nixos-unstable)
- `pkgsRocm.python3Packages.xgrammar` (0.1.24@nixos-25.11, 0.1.31@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/mlc-ai/xgrammar/security/advisories/GHSA-7rgv-gqhr-fxg3
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/497289
