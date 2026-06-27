From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bytes::Random::Secure::Tiny versions through 1.011 for Perl share internal state across forked processes
Date: Sat, 27 Jun 2026 09:25:06 +0000
Message-ID: <535964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535964
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2018)

## [CVE-2026-11702](https://nvd.nist.gov/vuln/detail/CVE-2026-11702)

**7.5 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Bytes::Random::Secure::Tiny versions through 1.011 for Perl share internal state across forked processes**
Bytes::Random::Secure::Tiny versions through 1.011 for Perl share internal state across forked processes.

When an object is initialised before forking, then the internal state for the PRNG is shared across processes and identical random streams will be produced.

Secrets generated in multiprocess applications are predictable across processes.

### References

- https://github.com/daoswald/Bytes-Random-Secure-Tiny/issues/6 (`issue-tracking`)
- https://github.com/daoswald/Bytes-Random-Secure-Tiny/pull/7 (`issue-tracking`)
- https://security.metacpan.org/patches/B/Bytes-Random-Secure-Tiny/1.011/CVE-2026-11702-r1.patch (`patch`)
- https://www.cve.org/CVERecord?id=CVE-2026-41564 (`related`)

### Affected packages

- `perlPackages.BytesRandomSecureTiny` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perlPackages.BytesRandomSecureTiny+in%3Atitle+-%3E+in%3Atitle))
  - 1.011@nixos-26.05
  - 1.011@nixos-unstable
- `perl5Packages.BytesRandomSecureTiny` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perl5Packages.BytesRandomSecureTiny+in%3Atitle+-%3E+in%3Atitle))
  - 1.011@nixos-26.05
  - 1.011@nixos-unstable
- `perl538Packages.BytesRandomSecureTiny` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perl538Packages.BytesRandomSecureTiny+in%3Atitle+-%3E+in%3Atitle))
- `perl540Packages.BytesRandomSecureTiny` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perl540Packages.BytesRandomSecureTiny+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @stigtsp

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/535964
