From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Insufficient validation of HTTPS and SVCB records
Date: Thu, 23 Apr 2026 09:34:56 +0000
Message-ID: <512723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512723
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-33611](https://nvd.nist.gov/vuln/detail/CVE-2026-33611)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1252)
- affected package maintainers: cc @Mic92, @NickCao

## Description

An operator allowed to use the REST API can cause the Authoritative server to produce invalid HTTPS or SVCB record data, which can in turn cause LMDB database corruption, if using the LMDB backend.

## References

- https://docs.powerdns.com/authoritative/security-advisories/powerdns-advisory-powerdns-2026-05.html

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:H/UI:N/S:U/C:N/I:H/A:H
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): High (H)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): High (H)

Affected packages
- `pdns` (4.9.8@nixos-25.11, 5.0.3@nixos-unstable)

## Additional comment
```
https://blog.powerdns.com/2026/04/22/powerdns-security-advisory-2026-05-for-powerdns-authoritative-server
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/512723
