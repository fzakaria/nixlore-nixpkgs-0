From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Deno has a Command Injection via Incomplete shell metacharacter blocklist in node:child_process
Date: Thu, 26 Feb 2026 14:08:19 +0000
Message-ID: <494379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494379
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-27190](https://nvd.nist.gov/vuln/detail/CVE-2026-27190)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0334)
- affected package maintainers: cc @ofalvai, @06kellyjac

## Description

Deno is a JavaScript, TypeScript, and WebAssembly runtime. Prior to 2.6.8, a command injection vulnerability exists in Deno's node:child_process implementation. This vulnerability is fixed in 2.6.8.

CVSS CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:H/I:H/A:H
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)

Affected packages
- `deno` (2.5.6@nixos-25.11, 2.6.9@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/denoland/deno/security/advisories/GHSA-hmh4-3xvx-q5hr
Upstream patch: https://github.com/denoland/deno/commit/9132ad958c83a0d0b199de12b69b877f63edab4c
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/494379
