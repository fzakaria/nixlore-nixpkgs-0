From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gnutls: gnutls: remote denial of service via crafted clienthello with invalid psk binder
Date: Fri, 01 May 2026 12:40:52 +0000
Message-ID: <515455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515455
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-1584](https://nvd.nist.gov/vuln/detail/CVE-2026-1584)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1342)
- affected package maintainers: cc @vcunat

## Description

A flaw was found in gnutls. A remote, unauthenticated attacker can exploit this vulnerability by sending a specially crafted ClientHello message with an invalid Pre-Shared Key (PSK) binder value during the TLS handshake. This can lead to a NULL pointer dereference, causing the server to crash and resulting in a remote Denial of Service (DoS) condition.

## References

- https://access.redhat.com/security/cve/CVE-2026-1584 (`vdb-entry`, `x_refsource_REDHAT`)
- [RHBZ#2435258](https://bugzilla.redhat.com/show_bug.cgi?id=2435258) (`issue-tracking`, `x_refsource_REDHAT`)

**7.5 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)

Affected packages
- `gnutls` (3.8.12@nixos-25.11, 3.8.12@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/515455
