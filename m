From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Crypt::DSA versions through 1.19 for Perl use 2-args open, allowing existing files to be modified
Date: Sat, 16 May 2026 10:56:17 +0000
Message-ID: <520810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520810
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-8704](https://nvd.nist.gov/vuln/detail/CVE-2026-8704)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1615)
- affected package maintainers: cc @stigtsp

## Description

Crypt::DSA versions through 1.19 for Perl use 2-args open, allowing existing files to be modified.

## References

- https://metacpan.org/release/TIMLEGGE/Crypt-DSA-1.20/changes (`release-notes`)
- https://metacpan.org/release/TIMLEGGE/Crypt-DSA-1.20/diff/TIMLEGGE/Crypt-DSA-1.19#lib/Crypt/DSA/Key.pm

Affected packages
- `perlPackages.CryptDSA` (1.17@nixos-25.11, 1.17@nixos-unstable)
- `perl5Packages.CryptDSA` (1.17@nixos-unstable)
- `perl538Packages.CryptDSA` (1.17@nixos-25.11)
- `perl540Packages.CryptDSA` (1.17@nixos-25.11)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/520810
