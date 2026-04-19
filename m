From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libgphoto2 has an OOB Read in ptp_unpack_EOS_FocusInfoEx
Date: Sun, 19 Apr 2026 15:25:00 +0000
Message-ID: <511435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511435
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-40341](https://nvd.nist.gov/vuln/detail/CVE-2026-40341)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1166)
- affected package maintainers: cc @jcumming

## Description

libgphoto2 is a camera access and control library. In versions up to and including 2.5.33, an out of bound read in ptp_unpack_EOS_FocusInfoEx could be used to crash libgphoto2 when processing input from untrusted USB devices. Commit c385b34af260595dfbb5f9329526be5158985987 contains a patch. No known workarounds are available.

## References

- [https://github.com/gphoto/libgphoto2/security/advisories/GHSA-vjx3-gjp6-r2g2](https://github.com/gphoto/libgphoto2/security/advisories/GHSA-vjx3-gjp6-r2g2) (`x_refsource_CONFIRM`)
- [https://github.com/gphoto/libgphoto2/commit/c385b34af260595dfbb5f9329526be5158985987](https://github.com/gphoto/libgphoto2/commit/c385b34af260595dfbb5f9329526be5158985987) (`x_refsource_MISC`)

**3.5 LOW** | CVSS:3.1/AV:P/AC:L/PR:N/UI:N/S:U/C:L/I:N/A:L
- CVSS version: 3.1
- Attack Vector (AV): Physical (P)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): Low (L)

Affected packages
- `libgphoto2` (2.5.32@nixos-25.11, 2.5.33@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/511435
