From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PdfDing: Password-protected share bypass via direct serve endpoint
Date: Thu, 02 Apr 2026 06:41:07 +0000
Message-ID: <505919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505919
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-34376](https://nvd.nist.gov/vuln/detail/CVE-2026-34376)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0941)
- affected package maintainers: cc @ethancedwards8, @Prince213, @wegank, @phanirithvij, @eljamm

## Description

PdfDing is a selfhosted PDF manager, viewer and editor offering a seamless user experience on multiple devices. Prior to version 1.7.0, an access-control vulnerability allows unauthenticated users to retrieve password-protected shared PDFs by directly calling the file-serving endpoint without completing the password verification flow. This results in unauthorized access to confidential documents that users expected to be protected by a shared-link password. This issue has been patched in version 1.7.0.

## References

- [https://github.com/mrmn2/PdfDing/security/advisories/GHSA-42x7-vvj4-4cj3](https://github.com/mrmn2/PdfDing/security/advisories/GHSA-42x7-vvj4-4cj3) (`x_refsource_CONFIRM`)
- [https://github.com/mrmn2/PdfDing/pull/294](https://github.com/mrmn2/PdfDing/pull/294) (`x_refsource_MISC`)
- [https://github.com/mrmn2/PdfDing/commit/ae579ea98c5603d1435e0d90e81d72151564088a](https://github.com/mrmn2/PdfDing/commit/ae579ea98c5603d1435e0d90e81d72151564088a) (`x_refsource_MISC`)
- [https://github.com/mrmn2/PdfDing/releases/tag/v1.7.0](https://github.com/mrmn2/PdfDing/releases/tag/v1.7.0) (`x_refsource_MISC`)

**7.5 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:N/A:N
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)

Affected packages
- `pdfding` (1.5.1@nixos-unstable)

## Additional comment
```
Advisory: https://github.com/mrmn2/PdfDing/security/advisories/GHSA-42x7-vvj4-4cj3
Patch: https://github.com/mrmn2/PdfDing/commit/ae579ea98c5603d1435e0d90e81d72151564088a
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/505919
