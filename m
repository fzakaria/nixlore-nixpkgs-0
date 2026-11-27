From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: WordPress Converter for Media plugin <= 6.7.2 - Sensitive Data Exposure vulnerability
Date: Fri, 27 Nov 2026 13:58:29 +0000
Message-ID: <594145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/594145
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3681)

## [CVE-2026-135006](https://tracker.security.nixos.org/suggestions/by-id/79384) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-135006))

**5.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**WordPress Converter for Media plugin <= 6.7.2 - Sensitive Data Exposure vulnerability**
Insertion of Sensitive Information into Externally-Accessible File or Directory vulnerability in Matt plugins Converter for Media webp-converter-for-media allows Retrieve Embedded Sensitive Data.This issue affects Converter for Media: from n/a through 6.7.2.

### References

- https://patchstack.com/database/wordpress/plugin/webp-converter-for-media/vulnerability/wordpress-converter-for-media-plugin-6-7-2-sensitive-data-exposure-vulnerability?_s_id=cve (`vdb-entry`)

## Affected packages

- `wordpressPackages.plugins.webp-converter-for-media` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wordpressPackages.plugins.webp-converter-for-media+in%3Atitle))
  - 6.6.5@master
  - 6.6.5@release-26.05
  - 6.6.5@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/594145
