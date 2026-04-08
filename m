From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gotenberg has a ReDoS via extraHttpHeaders scope feature
Date: Wed, 08 Apr 2026 12:21:06 +0000
Message-ID: <507903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507903
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-35458](https://nvd.nist.gov/vuln/detail/CVE-2026-35458)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0983)
- affected package maintainers: cc @pyrox0

## Description

Gotenberg is an API for converting document formats. In 8.29.1 and earlier, Gotenberg uses dlclark/regexp2 to compile user-supplied scope patterns without setting a proper timeout. Users with access to features using this logic can hang workers indefinitely.

## References

- [https://github.com/gotenberg/gotenberg/security/advisories/GHSA-fmwg-qcqh-m992](https://github.com/gotenberg/gotenberg/security/advisories/GHSA-fmwg-qcqh-m992) (`x_refsource_CONFIRM`)

Affected packages
- `gotenberg` (8.24.0@nixos-25.11, 8.27.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/507903
