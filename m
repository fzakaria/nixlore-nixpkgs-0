From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: In mutt before 2.3.2, the imap_auth_gss security level is mishandled.
Date: Wed, 06 May 2026 06:55:50 +0000
Message-ID: <517155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517155
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-43862](https://nvd.nist.gov/vuln/detail/CVE-2026-43862)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1377)
- affected package maintainers: cc @rnhmjoj

## Description

In mutt before 2.3.2, the imap_auth_gss security level is mishandled.

## References

- https://github.com/muttmua/mutt/commit/f547a849cdacb512800a5f477c27de217e1c8151

**3.7 LOW** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:N/I:L/A:N
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): None (N)

Affected packages
- `mutt` (2.2.16@nixos-25.11, 2.3.2@nixos-unstable)

## Additional comment
```
https://www.openwall.com/lists/oss-security/2026/05/04/3
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/517155
