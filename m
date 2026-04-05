From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?In_OpenSSH_before_10.3,_a_file_downloaded_by_scp_may_=E2=80=A6?=
Date: Sun, 05 Apr 2026 19:03:51 +0000
Message-ID: <507029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507029
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-35385](https://nvd.nist.gov/vuln/detail/CVE-2026-35385)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0950)
- affected package maintainers: cc @philiptaron, @dasJ, @Conni2461, @helsinki-Jo, @wahjava

## Description

In OpenSSH before 10.3, a file downloaded by scp may be installed setuid or setgid, an outcome contrary to some users' expectations, if the download is performed as root with -O (legacy scp protocol) and without -p (preserve mode).

## References

- https://www.openssh.org/releasenotes.html#10.3p1
- https://www.openwall.com/lists/oss-security/2026/04/02/3

**7.5 HIGH** | CVSS:3.1/AV:N/AC:H/PR:N/UI:R/S:U/C:H/I:H/A:H
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)

Affected packages
- `openssh` (10.2p1@nixos-25.11, 10.2p1@nixos-unstable)
- `openssh_hpn` (10.2p1@nixos-25.11, 10.2p1@nixos-unstable)
- `openssh_gssapi` (10.2p1@nixos-25.11, 10.2p1@nixos-unstable)
- `opensshWithKerberos` (10.2p1@nixos-25.11, 10.2p1@nixos-unstable)
- `openssh_hpnWithKerberos` (10.2p1@nixos-25.11, 10.2p1@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/507029
