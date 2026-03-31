From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Botan: Missing OCSP Response Signature Verification Allows MitM Certificate Revocation Bypass
Date: Tue, 31 Mar 2026 11:53:30 +0000
Message-ID: <505322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505322
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-32883](https://nvd.nist.gov/vuln/detail/CVE-2026-32883)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0881)
- affected package maintainers: cc @7c6f434c, @thillux

## Description

Botan is a C++ cryptography library. From version 3.0.0 to before version 3.11.0, during X509 path validation, OCSP responses were checked for an appropriate status code, but critically omitted verifying the signature of the OCSP response itself. This issue has been patched in version 3.11.0.

**5.9 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:N/I:H/A:N
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): None (N)

Affected packages
- `botan3` (3.10.0@nixos-25.11, 3.11.0@nixos-unstable)

## Additional comment
```
https://github.com/randombit/botan/security/advisories/GHSA-9j2j-hqmc-hf5x
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/505322
