From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Sandbox escape in smolagents Local Python execution environment via dunder attributes
Date: Sat, 01 Nov 2025 17:03:28 +0000
Message-ID: <457579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457579
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2025-9959](https://nvd.nist.gov/vuln/detail/CVE-2025-9959)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2025-0005)
- affected package maintainers: cc `@fabaff`

## Description

Incomplete validation of dunder attributes allows an attacker to escape from the Local Python execution environment sandbox, enforced by smolagents. The attack requires a Prompt Injection in order to trick the agent to create malicious code.

CVSS CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:U/C:L/I:H/A:L
- CVSS version: 3.1
- Attack vector (AV): NETWORK
- Attack complexity (AC): LOW
- Privileges required (PR): NONE
- User interaction (UI): REQUIRED
- Scope (S): UNCHANGED
- Confidentiality impact (C): LOW
- Integrity impact (I): HIGH
- Availability impact (A): LOW

Affected packages
- `python312Packages.smolagents`
- `python313Packages.smolagents`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/457579
