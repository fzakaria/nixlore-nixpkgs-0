From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nomad vulnerable to arbitrary file read/write on client host through symlink attack
Date: Wed, 13 May 2026 09:07:21 +0000
Message-ID: <519712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519712
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-6959](https://nvd.nist.gov/vuln/detail/CVE-2026-6959)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1549)
- affected package maintainers: cc @rushmorem, @techknowlogick, @cottand

## Description

HashiCorp Nomad and Nomad Enterprise prior to 2.0.1 are vulnerable to arbitrary file read and write on the client host as the Nomad process user through a symlink attack. This vulnerability (CVE-2026-6959) is fixed in Nomad 2.0.1, 1.11.5 and 1.10.11.

## References

- https://discuss.hashicorp.com/t/hcsec-2026-14-nomad-arbitrary-file-read-write-on-client-host-through-symlink-attack/77416

**6.0 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:H/UI:N/S:C/C:N/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): High (H)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): High (H)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

Affected packages
- `nomad` (1.10.5@nixos-25.11, 1.11.3@nixos-unstable)
- `nomad_1_9` (1.9.7@nixos-25.11, 1.9.7@nixos-unstable)
- `nomad-pack` (0.4.0@nixos-25.11, 0.4.2@nixos-unstable)
- `nomad_1_10` (1.10.5@nixos-25.11, 1.10.5@nixos-unstable)
- `nomad_1_11` (1.11.3@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/519712
