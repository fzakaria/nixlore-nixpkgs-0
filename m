From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ONNX: Null Pointer Dereference in Upsample Version Converter Adapter (Zero Inputs)
Date: Thu, 09 Jul 2026 09:18:32 +0000
Message-ID: <539898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539898
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2121)

## [CVE-2026-44512](https://nvd.nist.gov/vuln/detail/CVE-2026-44512)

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

**ONNX: Null Pointer Dereference in Upsample Version Converter Adapter (Zero Inputs)**
Open Neural Network Exchange (ONNX) is an open standard for machine learning interoperability. From 1.9.0 before 1.22.0, onnx.version_converter.convert_version() can dereference a null pointer in Upsample_6_7::adapt_upsample_6_7() in onnx/version_converter/adapters/upsample_6_7.h when processing an untrusted model with an Upsample node that has zero inputs, causing an unrecoverable denial of service. This issue is fixed in version 1.22.0.

### References

- [https://github.com/onnx/onnx/security/advisories/GHSA-hwpq-hmq9-wj77](https://github.com/onnx/onnx/security/advisories/GHSA-hwpq-hmq9-wj77) (`x_refsource_CONFIRM`)
- [https://github.com/onnx/onnx/pull/7813](https://github.com/onnx/onnx/pull/7813) (`x_refsource_MISC`)
- [https://github.com/onnx/onnx/commit/cd310408165ad47c3cd7eb2b86cb5b80aa2e4fdf](https://github.com/onnx/onnx/commit/cd310408165ad47c3cd7eb2b86cb5b80aa2e4fdf) (`x_refsource_MISC`)
- [https://github.com/onnx/onnx/releases/tag/v1.22.0](https://github.com/onnx/onnx/releases/tag/v1.22.0) (`x_refsource_MISC`)

### Affected packages

- `onnx` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+onnx+in%3Atitle+-%3E+in%3Atitle))
  - 1.21.0@nixos-26.05
  - 1.21.0@nixos-unstable
Affected package maintainers: cc @ConnorBaker, @acairncross

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/539898
