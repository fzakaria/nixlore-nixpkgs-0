From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nebula Has Possible Blocklist Bypass via ECDSA Signature Malleability
Date: Sat, 07 Feb 2026 17:42:47 +0000
Message-ID: <488022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488022
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-25793](https://nvd.nist.gov/vuln/detail/CVE-2026-25793)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0140)
- affected package maintainers: cc @numinit, @Br1ght0ne

## Description

Nebula is a scalable overlay networking tool. In versions from 1.7.0 to 1.10.2, when using P256 certificates (which is not the default configuration), it is possible to evade a blocklist entry created against the fingerprint of a certificate by using ECDSA Signature Malleability to use a copy of the certificate with a different fingerprint. This issue has been patched in version 1.10.3.

Affected packages
- `nebula` (1.10.0@nixos-25.11, 1.10.0@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/slackhq/nebula/security/advisories/GHSA-69x3-g4r3-p962
Upstream patch: https://github.com/slackhq/nebula/commit/f573e8a26695278f9d71587390fbfe0d0933aa21
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/488022
