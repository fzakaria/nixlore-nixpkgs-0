From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Glances exposes the REST API without authentication
Date: Fri, 10 Apr 2026 15:46:19 +0000
Message-ID: <508658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508658
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-32596](https://nvd.nist.gov/vuln/detail/CVE-2026-32596)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1040)
- affected package maintainers: cc @primeos, @k0ral, @MiniHarinn

## Description

Glances is an open-source system cross-platform monitoring tool. Prior to 4.5.2, Glances web server runs without authentication by default when started with `glances -w`, exposing REST API with sensitive system information including process command-lines containing credentials (passwords, API keys, tokens) to any network client. Version 4.5.2 fixes the issue.

## References

- [https://github.com/nicolargo/glances/security/advisories/GHSA-wvxv-4j8q-4wjq](https://github.com/nicolargo/glances/security/advisories/GHSA-wvxv-4j8q-4wjq) (`x_refsource_CONFIRM`)
- [https://github.com/nicolargo/glances/commit/208d876118fea5758970f33fd7474908bd403d25](https://github.com/nicolargo/glances/commit/208d876118fea5758970f33fd7474908bd403d25) (`x_refsource_MISC`)

Affected packages
- `glances` (4.3.3@nixos-25.11, 4.5.0.5@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/508658
