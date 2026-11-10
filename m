From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.wagtail: security issues < 7.4.3 (backport needed)
Date: Tue, 10 Nov 2026 14:20:48 +0000
Message-ID: <586136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/586136
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3436)

## [CVE-2026-125106](https://tracker.security.nixos.org/suggestions/by-id/68768) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-125106))

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Wagtail: Improper restriction handling on Page translation API endpoint**
Wagtail is an open source content management system built on Django. Prior to 7.0.9, 7.3.4, 7.4.3, and 8.0rc2, a Wagtail CMS user with the submit translations permission can call the Admin API copy for translation action for a source page that the user cannot edit. The action copies the inaccessible page into a translation, allowing the user to view its contents despite the missing source-page edit permission. This issue is fixed in versions 7.0.9, 7.3.4, 7.4.3, and 8.0rc2.

### References

- [https://github.com/wagtail/wagtail/security/advisories/GHSA-jm5p-837g-rv8g](https://github.com/wagtail/wagtail/security/advisories/GHSA-jm5p-837g-rv8g) (`x_refsource_CONFIRM`)
- [https://github.com/wagtail/wagtail/commit/1fcf3ce3dbd6cfd54980a28fd61bd1de03ce819d](https://github.com/wagtail/wagtail/commit/1fcf3ce3dbd6cfd54980a28fd61bd1de03ce819d) (`x_refsource_MISC`)
- [https://github.com/wagtail/wagtail/commit/344ef54f6c2fa8c03921125ee46697d319fdc652](https://github.com/wagtail/wagtail/commit/344ef54f6c2fa8c03921125ee46697d319fdc652) (`x_refsource_MISC`)
- [https://github.com/wagtail/wagtail/commit/3c28e5ac3b1cd12eeb9a3a23e0949e7786305b2e](https://github.com/wagtail/wagtail/commit/3c28e5ac3b1cd12eeb9a3a23e0949e7786305b2e) (`x_refsource_MISC`)
- [https://github.com/wagtail/wagtail/commit/ac853cfb575ccd6868e7454f26064b8f3daabd4a](https://github.com/wagtail/wagtail/commit/ac853cfb575ccd6868e7454f26064b8f3daabd4a) (`x_refsource_MISC`)
- [https://github.com/wagtail/wagtail/releases/tag/v7.0.9](https://github.com/wagtail/wagtail/releases/tag/v7.0.9) (`x_refsource_MISC`)
- [https://github.com/wagtail/wagtail/releases/tag/v7.3.4](https://github.com/wagtail/wagtail/releases/tag/v7.3.4) (`x_refsource_MISC`)
- [https://github.com/wagtail/wagtail/releases/tag/v7.4.3](https://github.com/wagtail/wagtail/releases/tag/v7.4.3) (`x_refsource_MISC`)
- [https://github.com/wagtail/wagtail/releases/tag/v8.0rc2](https://github.com/wagtail/wagtail/releases/tag/v8.0rc2) (`x_refsource_MISC`)

## [CVE-2026-123819](https://tracker.security.nixos.org/suggestions/by-id/68899) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-123819))

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Wagtail:  Improper permission handling when copying snippets**
Wagtail is an open source content management system built on Django. Prior to 7.0.9, 7.3.4, 7.4.3, and 8.0rc2, a CMS user who has add permission for a snippet model but lacks change and view permission for an existing snippet can access the snippet copy view and copy that source object. The copy operation reveals the contents of a snippet that the user is not authorized to view. This issue is fixed in versions 7.0.9, 7.3.4, 7.4.3, and 8.0rc2.

### References

- [https://github.com/wagtail/wagtail/security/advisories/GHSA-x5cx-w6p2-mxf2](https://github.com/wagtail/wagtail/security/advisories/GHSA-x5cx-w6p2-mxf2) (`x_refsource_CONFIRM`)
- [https://github.com/wagtail/wagtail/commit/03ecdb63b82fa87a4932c08bc4cdd9a99339f6d4](https://github.com/wagtail/wagtail/commit/03ecdb63b82fa87a4932c08bc4cdd9a99339f6d4) (`x_refsource_MISC`)
- [https://github.com/wagtail/wagtail/commit/5afd40f0bc04f7986256ced8ec959af30e1446be](https://github.com/wagtail/wagtail/commit/5afd40f0bc04f7986256ced8ec959af30e1446be) (`x_refsource_MISC`)
- [https://github.com/wagtail/wagtail/commit/aebf89233c0cc9739e240e1112d705e0c995f79c](https://github.com/wagtail/wagtail/commit/aebf89233c0cc9739e240e1112d705e0c995f79c) (`x_refsource_MISC`)
- [https://github.com/wagtail/wagtail/commit/c06183cc9c9590e4585f27899173bc741bbbcb10](https://github.com/wagtail/wagtail/commit/c06183cc9c9590e4585f27899173bc741bbbcb10) (`x_refsource_MISC`)
- [https://github.com/wagtail/wagtail/releases/tag/v7.0.9](https://github.com/wagtail/wagtail/releases/tag/v7.0.9) (`x_refsource_MISC`)
- [https://github.com/wagtail/wagtail/releases/tag/v7.3.4](https://github.com/wagtail/wagtail/releases/tag/v7.3.4) (`x_refsource_MISC`)
- [https://github.com/wagtail/wagtail/releases/tag/v7.4.3](https://github.com/wagtail/wagtail/releases/tag/v7.4.3) (`x_refsource_MISC`)
- [https://github.com/wagtail/wagtail/releases/tag/v8.0rc2](https://github.com/wagtail/wagtail/releases/tag/v8.0rc2) (`x_refsource_MISC`)

### Additional comment
```
Stable needs a backport
```
## [CVE-2026-125105](https://tracker.security.nixos.org/suggestions/by-id/68536) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-125105))

**3.7 LOW** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Wagtail: Identification of documents by SHA1 hash**
Wagtail is an open source content management system built on Django. Prior to 7.0.9, 7.3.4, 7.4.3, and 8.0rc2, Wagtail applies ETag conditional request processing to the document serve endpoint before document permission and filename checks complete. An unauthenticated attacker who knows a document ID and a candidate SHA1 hash can submit If-Match or If-None-Match and distinguish the response, revealing whether that hash is present in the document library. The issue does not expose document contents, filenames, other metadata, or information about hashes the attacker does not already know. This issue is fixed in versions 7.0.9, 7.3.4, 7.4.3, and 8.0rc2.

### References

- [https://github.com/wagtail/wagtail/security/advisories/GHSA-92hv-j533-69wc](https://github.com/wagtail/wagtail/security/advisories/GHSA-92hv-j533-69wc) (`x_refsource_CONFIRM`)
- [https://github.com/wagtail/wagtail/commit/2db8a92ab888467bdd008b8e098c3d94d7da25f3](https://github.com/wagtail/wagtail/commit/2db8a92ab888467bdd008b8e098c3d94d7da25f3) (`x_refsource_MISC`)
- [https://github.com/wagtail/wagtail/commit/a1402376889be87cfc413cf9f2694a547d2b77c7](https://github.com/wagtail/wagtail/commit/a1402376889be87cfc413cf9f2694a547d2b77c7) (`x_refsource_MISC`)
- [https://github.com/wagtail/wagtail/commit/c4c38746855a562f451838fbfe0c77dab2c61829](https://github.com/wagtail/wagtail/commit/c4c38746855a562f451838fbfe0c77dab2c61829) (`x_refsource_MISC`)
- [https://github.com/wagtail/wagtail/commit/f05649908fb727035108194792fb5e4f9bb6c1b8](https://github.com/wagtail/wagtail/commit/f05649908fb727035108194792fb5e4f9bb6c1b8) (`x_refsource_MISC`)
- [https://github.com/wagtail/wagtail/releases/tag/v7.0.9](https://github.com/wagtail/wagtail/releases/tag/v7.0.9) (`x_refsource_MISC`)
- [https://github.com/wagtail/wagtail/releases/tag/v7.3.4](https://github.com/wagtail/wagtail/releases/tag/v7.3.4) (`x_refsource_MISC`)
- [https://github.com/wagtail/wagtail/releases/tag/v7.4.3](https://github.com/wagtail/wagtail/releases/tag/v7.4.3) (`x_refsource_MISC`)
- [https://github.com/wagtail/wagtail/releases/tag/v8.0rc2](https://github.com/wagtail/wagtail/releases/tag/v8.0rc2) (`x_refsource_MISC`)

## [CVE-2026-123820](https://tracker.security.nixos.org/suggestions/by-id/68787) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-123820))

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

**Wagtail: Improper restriction handling on descendant collections in Documents and Images API**
Wagtail is an open source content management system built on Django. Prior to 7.0.9, 7.3.4, 7.4.3, and 8.0rc2, the Wagtail Documents and Images API V2 excludes directly restricted collections but fails to exclude their descendant collections, even though descendants inherit ancestor view restrictions. An API user can therefore list the filenames and names of documents and images stored in descendant collections that should remain private. This issue is fixed in versions 7.0.9, 7.3.4, 7.4.3, and 8.0rc2.

### References

- [https://github.com/wagtail/wagtail/security/advisories/GHSA-c2xx-cjmh-9q8f](https://github.com/wagtail/wagtail/security/advisories/GHSA-c2xx-cjmh-9q8f) (`x_refsource_CONFIRM`)
- [https://github.com/wagtail/wagtail/commit/320c37ed4624702d3864ce2364ce8536b2ce5115](https://github.com/wagtail/wagtail/commit/320c37ed4624702d3864ce2364ce8536b2ce5115) (`x_refsource_MISC`)
- [https://github.com/wagtail/wagtail/commit/9a69e0ad153c515ddd86ddd33d2c9d2554201568](https://github.com/wagtail/wagtail/commit/9a69e0ad153c515ddd86ddd33d2c9d2554201568) (`x_refsource_MISC`)
- [https://github.com/wagtail/wagtail/commit/b8a2040dfcdb97498b746254ad8bb4e47e21358c](https://github.com/wagtail/wagtail/commit/b8a2040dfcdb97498b746254ad8bb4e47e21358c) (`x_refsource_MISC`)
- [https://github.com/wagtail/wagtail/commit/cba80389067121c0fae41a3312e2daf76f0eb206](https://github.com/wagtail/wagtail/commit/cba80389067121c0fae41a3312e2daf76f0eb206) (`x_refsource_MISC`)
- [https://github.com/wagtail/wagtail/releases/tag/v7.0.9](https://github.com/wagtail/wagtail/releases/tag/v7.0.9) (`x_refsource_MISC`)
- [https://github.com/wagtail/wagtail/releases/tag/v7.3.4](https://github.com/wagtail/wagtail/releases/tag/v7.3.4) (`x_refsource_MISC`)
- [https://github.com/wagtail/wagtail/releases/tag/v7.4.3](https://github.com/wagtail/wagtail/releases/tag/v7.4.3) (`x_refsource_MISC`)
- [https://github.com/wagtail/wagtail/releases/tag/v8.0rc2](https://github.com/wagtail/wagtail/releases/tag/v8.0rc2) (`x_refsource_MISC`)

### Additional comment
```
Needs a backport
```
## Affected packages

- `python313Packages.wagtail` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.wagtail+in%3Atitle))
  - 7.4.3@master
  - 7.4.1@release-26.05
- `python314Packages.wagtail` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.wagtail+in%3Atitle))
  - 7.4.3@master
  - 7.4.1@release-26.05

## Affected package maintainers

@sephii

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/586136
