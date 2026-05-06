From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mutt before 2.3.2 has a show_sig_summary NULL pointer dereference.
Date: Wed, 06 May 2026 07:07:52 +0000
Message-ID: <517165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517165
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-43864](https://nvd.nist.gov/vuln/detail/CVE-2026-43864)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1381)
- affected package maintainers: cc @rnhmjoj

## Description

mutt before 2.3.2 has a show_sig_summary NULL pointer dereference.

## References

- https://github.com/muttmua/mutt/commit/ebfa2969042d89303d15334193fcc32866c8a8df

**2.5 LOW** | CVSS:3.1/AV:L/AC:H/PR:N/UI:R/S:U/C:N/I:N/A:L
- CVSS version: 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)

Affected packages
- `mutt` (2.2.16@nixos-25.11, 2.3.2@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/517165
