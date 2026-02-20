From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Go Ethereum affected by DoS via malicious p2p message
Date: Fri, 20 Feb 2026 07:43:42 +0000
Message-ID: <492394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/492394
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-26313](https://nvd.nist.gov/vuln/detail/CVE-2026-26313)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0288)
- affected package maintainers: cc @asymmetric, @RaghavSood

## Description

go-ethereum (geth) is a golang execution layer implementation of the Ethereum protocol. Prior to version 1.17.0, an attacker can cause high memory usage by sending a specially-crafted p2p message. The issue is resolved in the v1.17.0 release.

Affected packages
- `go-ethereum` (1.16.5@nixos-25.11, 1.16.8@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/ethereum/go-ethereum/security/advisories/GHSA-689v-6xwf-5jf3
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/492394
