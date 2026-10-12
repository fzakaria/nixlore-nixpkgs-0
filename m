From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Heap-based_buffer_overflow_vulnerability_in_Samsung_Opensource_?= =?utf-8?q?rlottie_allows_Buffer_=E2=80=A6?=
Date: Mon, 12 Oct 2026 14:59:53 +0000
Message-ID: <573228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/573228
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2977)

## [CVE-2026-108978](https://tracker.security.nixos.org/suggestions/by-id/51197) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-108978))

**5.5 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Heap-based buffer overflow vulnerability in Samsung Opensource rlottie allows Buffer …**
Heap-based buffer overflow vulnerability in Samsung Opensource rlottie allows Buffer Overflow via Environment Variables.

This issue affects rlottie: e57b094f03c39a751a1fded6f7d6c13f1ed95ec9.

### References

- https://github.com/Samsung/rlottie/pull/609/

## Affected packages

- `rlottie` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rlottie+in%3Atitle+-%3E+in%3Atitle))
  - 0.2-unstable-2026-10-01@master
  - 0.2-unstable-2025-10-01@release-25.11
  - 0.2-unstable-2026-09-11@release-26.05

## Affected package maintainers

@CRTified

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/573228
