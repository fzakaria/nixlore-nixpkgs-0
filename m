From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?NVIDIA_nvJPEG_contains_a_vulnerability_where_an_attacker_could_?= =?utf-8?q?cause_=E2=80=A6?=
Date: Wed, 04 Nov 2026 08:17:03 +0000
Message-ID: <583069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583069
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3321)

## [CVE-2026-65160](https://tracker.security.nixos.org/suggestions/by-id/65421) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-65160))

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

**NVIDIA nvJPEG contains a vulnerability where an attacker could cause …**
NVIDIA nvJPEG contains a vulnerability where an attacker could cause a divide-by-zero. A successful exploit of this vulnerability might lead to denial of service.

### References

- https://nvd.nist.gov/vuln/detail/CVE-2026-65160
- https://www.cve.org/CVERecord?id=CVE-2026-65160
- https://github.com/NVIDIA/product-security/tree/main/2026/5910

## Affected packages

- `cudaPackages.libnvjpeg` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+cudaPackages.libnvjpeg+in%3Atitle+-%3E+in%3Atitle))
  - 13.2.3.58@master
  - 12.4.0.76@release-26.05

## Affected package maintainers

@GaetanLepage, @ConnorBaker, @SomeoneSerge, @YorikSar, @ethancedwards8, @samuela

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/583069
