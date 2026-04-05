From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?OpenSSH_before_10.3_can_use_unintended_ECDSA_algorithms._Listin?= =?utf-8?q?g_of_=E2=80=A6?=
Date: Sun, 05 Apr 2026 19:03:47 +0000
Message-ID: <507028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507028
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-35387](https://nvd.nist.gov/vuln/detail/CVE-2026-35387)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0949)
- affected package maintainers: cc @philiptaron, @dasJ, @Conni2461, @helsinki-Jo, @wahjava

## Description

OpenSSH before 10.3 can use unintended ECDSA algorithms. Listing of any ECDSA algorithm in PubkeyAcceptedAlgorithms or HostbasedAcceptedAlgorithms is misinterpreted to mean all ECDSA algorithms.

## References

- https://www.openssh.org/releasenotes.html#10.3p1
- https://www.openwall.com/lists/oss-security/2026/04/02/3

**3.1 LOW** | CVSS:3.1/AV:N/AC:H/PR:L/UI:N/S:U/C:N/I:L/A:N
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): None (N)

Affected packages
- `openssh` (10.2p1@nixos-25.11, 10.2p1@nixos-unstable)
- `opensshTest` (10.2p1@nixos-25.11, 10.2p1@nixos-unstable)
- `openssh_hpn` (10.2p1@nixos-25.11, 10.2p1@nixos-unstable)
- `openssh_hpnWithKerberos` (10.2p1@nixos-25.11, 10.2p1@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/507028
