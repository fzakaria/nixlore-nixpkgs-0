From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?NVIDIA_TensorRT_contains_a_vulnerability_where_an_attacker_can_?= =?utf-8?q?cause_=E2=80=A6?=
Date: Wed, 07 Oct 2026 09:53:15 +0000
Message-ID: <571244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571244
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2915)

## [CVE-2026-65122](https://tracker.security.nixos.org/suggestions/by-id/49171) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-65122))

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

**NVIDIA TensorRT contains a vulnerability where an attacker can cause …**
NVIDIA TensorRT contains a vulnerability where an attacker can cause an out of bounds read. A successful exploit of this vulnerability may lead to denial of service.

### References

- https://nvd.nist.gov/vuln/detail/CVE-2026-65122
- https://www.cve.org/CVERecord?id=CVE-2026-65122
- https://github.com/NVIDIA/product-security/tree/main/2026/5891

## Affected packages

- `cudaPackages.tensorrt` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+cudaPackages.tensorrt+in%3Atitle+-%3E+in%3Atitle))
- `python313Packages.tensorrt` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.tensorrt+in%3Atitle+-%3E+in%3Atitle))
- `python314Packages.tensorrt` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.tensorrt+in%3Atitle+-%3E+in%3Atitle))
- `cudaPackages.tensorrt-samples` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+cudaPackages.tensorrt-samples+in%3Atitle+-%3E+in%3Atitle))

## Affected package maintainers

@samuela, @GaetanLepage, @ConnorBaker, @ethancedwards8, @SomeoneSerge, @YorikSar

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/571244
