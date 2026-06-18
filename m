From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?snes9x_1.63_allows_an_out-of-bounds_write_and_denial_of_service?= =?utf-8?q?_=E2=80=A6?=
Date: Thu, 18 Jun 2026 08:25:27 +0000
Message-ID: <532926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532926
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1944)

## [CVE-2026-39199](https://nvd.nist.gov/vuln/detail/CVE-2026-39199)

**2.9 LOW** | CVSS:3.1/AV:L/AC:H/PR:N/UI:N/S:U/C:N/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**snes9x 1.63 allows an out-of-bounds write and denial of service …**
snes9x 1.63 allows an out-of-bounds write and denial of service via a crafted .ups file.

### References

- https://github.com/snes9xgit/snes9x/issues/1035
- https://karansaini.com/snes9x-oob-write/
- https://github.com/snes9xgit/snes9x/commit/96b366100172723f6314c40e237b370f4f7b59f4

### Affected packages

- `snes9x` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+snes9x+in%3Atitle+-%3E+in%3Atitle))
  - 1.63@nixos-26.05
  - 1.63@nixos-unstable
- `snes9x-gtk` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+snes9x-gtk+in%3Atitle+-%3E+in%3Atitle))
  - 1.63@nixos-26.05
  - 1.63@nixos-unstable
Affected package maintainers: cc @qknight, @thiagokokada, @sugar700

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/532926
