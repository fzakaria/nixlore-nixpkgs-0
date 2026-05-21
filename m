From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?NVIDIA_TensorRT_contains_a_vulnerability_where_an_attacker_coul?= =?utf-8?q?d_cause_=E2=80=A6?=
Date: Thu, 21 May 2026 08:28:07 +0000
Message-ID: <522570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/522570
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-24188](https://nvd.nist.gov/vuln/detail/CVE-2026-24188)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1705)
- affected package maintainers: cc @samuela, @SomeoneSerge, @GaetanLepage, @ConnorBaker, @prusnak, @YorikSar

## Description

NVIDIA TensorRT contains a vulnerability where an attacker could cause an out-of-bounds write. A successful exploit of this vulnerability might lead to data tampering.

## References

- https://nvd.nist.gov/vuln/detail/CVE-2026-24188
- https://www.cve.org/CVERecord?id=CVE-2026-24188
- https://nvidia.custhelp.com/app/answers/detail/a_id/5836

**8.2 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:H/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): Low (L)

Affected packages
- `cudaPackages.tensorrt` (10.14.1.48@nixos-25.11, 10.14.1.48@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/522570
