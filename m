From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Aardvark-dns has incorrect error handling for malformed tcp packets
Date: Wed, 08 Apr 2026 12:21:36 +0000
Message-ID: <507906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507906
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-35406](https://nvd.nist.gov/vuln/detail/CVE-2026-35406)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0986)
- affected package maintainers: cc @saschagrunert, @vdemeester

## Description

Aardvark-dns is an authoritative dns server for A/AAAA container records. From 1.16.0 to 1.17.0, a truncated TCP DNS query followed by a connection reset causes aardvark-dns to enter an unrecoverable infinite error loop at 100% CPU. This vulnerability is fixed in 1.17.1.

## References

- [https://github.com/containers/aardvark-dns/security/advisories/GHSA-hfpq-x728-986j](https://github.com/containers/aardvark-dns/security/advisories/GHSA-hfpq-x728-986j) (`x_refsource_CONFIRM`)
- [https://github.com/containers/aardvark-dns/commit/3b49ea7b38bdea134b7f03256f2e13f44ce73bb1](https://github.com/containers/aardvark-dns/commit/3b49ea7b38bdea134b7f03256f2e13f44ce73bb1) (`x_refsource_MISC`)
- [https://github.com/containers/aardvark-dns/releases/tag/v1.17.1](https://github.com/containers/aardvark-dns/releases/tag/v1.17.1) (`x_refsource_MISC`)

**6.2 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version: 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)

Affected packages
- `aardvark-dns` (1.16.0@nixos-25.11, 1.17.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/507906
