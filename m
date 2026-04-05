From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?OpenSSH_before_10.3_mishandles_the_authorized=5Fkeys_principals?= =?utf-8?q?_option_in_uncommon_=E2=80=A6?=
Date: Sun, 05 Apr 2026 19:03:44 +0000
Message-ID: <507027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507027
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-35414](https://nvd.nist.gov/vuln/detail/CVE-2026-35414)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0948)
- affected package maintainers: cc @philiptaron, @dasJ, @Conni2461, @helsinki-Jo, @wahjava

## Description

OpenSSH before 10.3 mishandles the authorized_keys principals option in uncommon scenarios involving a principals list in conjunction with a Certificate Authority that makes certain use of comma characters.

## References

- https://www.openssh.org/releasenotes.html#10.3p1
- https://www.openwall.com/lists/oss-security/2026/04/02/3

**4.2 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:L/UI:N/S:U/C:L/I:L/A:N
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): None (N)

Affected packages
- `openssh` (10.2p1@nixos-25.11, 10.2p1@nixos-unstable)
- `openssh_hpn` (10.2p1@nixos-25.11, 10.2p1@nixos-unstable)
- `openssh_gssapi` (10.2p1@nixos-25.11, 10.2p1@nixos-unstable)
- `opensshWithKerberos` (10.2p1@nixos-25.11, 10.2p1@nixos-unstable)
- `openssh_hpnWithKerberos` (10.2p1@nixos-25.11, 10.2p1@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/507027
