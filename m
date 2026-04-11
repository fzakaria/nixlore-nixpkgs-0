From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?LiteLLM_through_2026-04-08_allows_remote_attackers_to_execute_a?= =?utf-8?q?rbitrary_code_=E2=80=A6?=
Date: Sat, 11 Apr 2026 08:51:22 +0000
Message-ID: <508886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508886
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-40217](https://nvd.nist.gov/vuln/detail/CVE-2026-40217)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1056)
- affected package maintainers: cc @happysalada

## Description

LiteLLM through 2026-04-08 allows remote attackers to execute arbitrary code via bytecode rewriting at the /guardrails/test_custom_code URI.

## References

- https://www.x41-dsec.de/lab/advisories/x41-2026-001-litellm/

**8.8 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:H/A:H
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)

Affected packages
- `litellm` (1.75.5@nixos-25.11, 1.82.3@nixos-unstable)
- `python312Packages.litellm` (1.75.5@nixos-25.11)
- `python313Packages.litellm` (1.75.5@nixos-25.11, 1.82.3@nixos-unstable)
- `python314Packages.litellm` (1.82.3@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/508886
