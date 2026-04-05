From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?OpenSSH_before_10.3_omits_connection_multiplexing_confirmation_?= =?utf-8?q?for_proxy-mode_multiplexing_=E2=80=A6?=
Date: Sun, 05 Apr 2026 19:03:41 +0000
Message-ID: <507026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507026
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-35388](https://nvd.nist.gov/vuln/detail/CVE-2026-35388)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0947)
- affected package maintainers: cc @philiptaron, @dasJ, @Conni2461, @helsinki-Jo, @wahjava

## Description

OpenSSH before 10.3 omits connection multiplexing confirmation for proxy-mode multiplexing sessions.

## References

- https://www.openssh.org/releasenotes.html#10.3p1
- https://www.openwall.com/lists/oss-security/2026/04/02/3

**2.5 LOW** | CVSS:3.1/AV:L/AC:H/PR:N/UI:R/S:U/C:N/I:L/A:N
- CVSS version: 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): None (N)

Affected packages
- `openssh` (10.2p1@nixos-25.11, 10.2p1@nixos-unstable)
- `openssh_hpn` (10.2p1@nixos-25.11, 10.2p1@nixos-unstable)
- `openssh_gssapi` (10.2p1@nixos-25.11, 10.2p1@nixos-unstable)
- `opensshWithKerberos` (10.2p1@nixos-25.11, 10.2p1@nixos-unstable)
- `openssh_hpnWithKerberos` (10.2p1@nixos-25.11, 10.2p1@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/507026
