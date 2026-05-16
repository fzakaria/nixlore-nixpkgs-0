From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Crypt::DSA versions before 1.20 for Perl generate seeds using rand
Date: Sat, 16 May 2026 10:59:12 +0000
Message-ID: <520847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520847
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-8700](https://nvd.nist.gov/vuln/detail/CVE-2026-8700)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1650)
- affected package maintainers: cc @stigtsp

## Description

Crypt::DSA versions before 1.20 for Perl generate seeds using rand.

Seeds were generated using Perl's built-in rand function, which is predictable and unsuitable for security usage.

## References

- https://metacpan.org/release/TIMLEGGE/Crypt-DSA-1.20/changes (`release-notes`)
- https://metacpan.org/release/TIMLEGGE/Crypt-DSA-1.20/diff/TIMLEGGE/Crypt-DSA-1.19#lib/Crypt/DSA/KeyChain.pm

Affected packages
- `perlPackages.CryptDSA` (1.17@nixos-25.11, 1.17@nixos-unstable)
- `perl5Packages.CryptDSA` (1.17@nixos-unstable)
- `perl538Packages.CryptDSA` (1.17@nixos-25.11)
- `perl540Packages.CryptDSA` (1.17@nixos-25.11)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/520847
