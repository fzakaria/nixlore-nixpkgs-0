From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Go Ethereum affected by DoS via malicious p2p message
Date: Fri, 20 Feb 2026 07:43:40 +0000
Message-ID: <492393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/492393
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-26314](https://nvd.nist.gov/vuln/detail/CVE-2026-26314)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0287)
- affected package maintainers: cc @asymmetric, @RaghavSood

## Description

go-ethereum (geth) is a golang execution layer implementation of the Ethereum protocol. Prior to version 1.16.9, a vulnerable node can be forced to shutdown/crash using a specially crafted message. The problem is resolved in the v1.16.9 and v1.17.0 releases of Geth.

Affected packages
- `go-ethereum` (1.16.5@nixos-25.11, 1.16.8@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/ethereum/go-ethereum/security/advisories/GHSA-2gjw-fg97-vg3r
Upstream patch: https://github.com/ethereum/go-ethereum/commit/895a8597cb16c02203e38707ed2d1da5c500fe60
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/492393
