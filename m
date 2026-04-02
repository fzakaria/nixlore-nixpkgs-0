From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: File Browser is vulnerable to Stored Cross-site Scripting via crafted EPUB file
Date: Thu, 02 Apr 2026 06:38:42 +0000
Message-ID: <505913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505913
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-34529](https://nvd.nist.gov/vuln/detail/CVE-2026-34529)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0936)
- affected package maintainers: cc @HritwikSinghal

## Description

File Browser is a file managing interface for uploading, deleting, previewing, renaming, and editing files within a specified directory. Prior to version 2.62.2, the EPUB preview function in File Browser is vulnerable to Stored Cross-Site Scripting (XSS). JavaScript embedded in a crafted EPUB file executes in the victim's browser when they preview the file. This issue has been patched in version 2.62.2.

## References

- [https://github.com/filebrowser/filebrowser/security/advisories/GHSA-5vpr-4fgw-f69h](https://github.com/filebrowser/filebrowser/security/advisories/GHSA-5vpr-4fgw-f69h) (`x_refsource_CONFIRM`)
- [https://github.com/filebrowser/filebrowser/releases/tag/v2.62.2](https://github.com/filebrowser/filebrowser/releases/tag/v2.62.2) (`x_refsource_MISC`)

**7.6 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:R/S:C/C:H/I:L/A:N
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): Low (L)
- Availability (A): None (N)

Affected packages
- `filebrowser` (2.61.2@nixos-25.11, 2.61.2@nixos-unstable)

## Additional comment
```
Advisory: https://github.com/filebrowser/filebrowser/security/advisories/GHSA-5vpr-4fgw-f69h
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/505913
