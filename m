From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Emacs: emacs: memory corruption vulnerability when processing svg css
Date: Thu, 23 Apr 2026 09:34:24 +0000
Message-ID: <512710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512710
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-6861](https://nvd.nist.gov/vuln/detail/CVE-2026-6861)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1239)
- affected package maintainers: cc @jwiegley, @AndersonTorres, @adisbladis, @panchoh

## Description

A flaw was found in GNU Emacs. This vulnerability, a memory corruption issue, occurs when Emacs processes specially crafted SVG (Scalable Vector Graphics) CSS (Cascading Style Sheets) data. A local user could exploit this by convincing a victim to open a malicious SVG file, which may lead to a denial of service (DoS) or potentially information disclosure.

## References

- https://access.redhat.com/security/cve/CVE-2026-6861 (`x_refsource_REDHAT`, `vdb-entry`)
- [RHBZ#2459992](https://bugzilla.redhat.com/show_bug.cgi?id=2459992) (`issue-tracking`, `x_refsource_REDHAT`)

**6.1 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:N/I:L/A:H
- CVSS version: 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): High (H)

Affected packages
- `emacs` (30.2@nixos-25.11, 30.2@nixos-unstable)

## Additional comment
```
Patch: https://cgit.git.savannah.gnu.org/cgit/emacs.git/commit/?h=emacs-30&id=8f535370b9efbc91673b20c6987a5cae4f6dc562
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/512710
