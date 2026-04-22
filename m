From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenFGA has Improper Policy Enforcement
Date: Wed, 22 Apr 2026 14:51:17 +0000
Message-ID: <512410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512410
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-41131](https://nvd.nist.gov/vuln/detail/CVE-2026-41131)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1207)
- affected package maintainers: cc @jlesquembre

## Description

OpenFGA is an authorization/permission engine built for developers. Prior to version 1.14.1, in specific scenarios, models using conditions with caching enabled can result in two different check requests producing the same cache key. This could result in OpenFGA reusing an earlier cached result for a subsequent request. The preconditions for vulnerability are the model having relations which rely on condition evaluation and the user having caching enabled. OpenFGA v1.14.1 contains a fix.

## References

- [https://github.com/openfga/openfga/security/advisories/GHSA-57j5-qwp2-vqp6](https://github.com/openfga/openfga/security/advisories/GHSA-57j5-qwp2-vqp6) (`x_refsource_CONFIRM`)

**5.0 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:L/UI:N/S:U/C:L/I:L/A:L
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): Low (L)

Affected packages
- `openfga` (1.11.1@nixos-25.11, 1.13.1@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/512410
