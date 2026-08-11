From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: discourse: security issues < 2026.1.7
Date: Tue, 11 Aug 2026 08:13:42 +0000
Message-ID: <551388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/551388
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org//issues/NIXPKGS-2026-2383)

## [CVE-2026-72725](https://nvd.nist.gov/vuln/detail/CVE-2026-72725)

**5.4 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:R/S:C/C:L/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Changed (C)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Discourse: Stored XSS in staff action logs injects staff UI**
Discourse is an open-source discussion platform. Prior to 2026.1.6, the staff action log model rendered unescaped previous and new value fields that could inject stored cross-site scripting into the staff interface. The issue is fixed in 2026.1.6, 2026.5.2, 2026.6.1, and 2026.7.0.

### References

- [https://github.com/discourse/discourse/security/advisories/GHSA-8x29-vv56-wj6v](https://github.com/discourse/discourse/security/advisories/GHSA-8x29-vv56-wj6v) (`x_refsource_CONFIRM`)
- [https://github.com/discourse/discourse/commit/66601a6e6eeeabfcb06d2f692d68534be12de082](https://github.com/discourse/discourse/commit/66601a6e6eeeabfcb06d2f692d68534be12de082) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/74ae22d85f4e13c7c7f2e3c13fce023feec7e033](https://github.com/discourse/discourse/commit/74ae22d85f4e13c7c7f2e3c13fce023feec7e033) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/fd44510b4303e7f8f0b42bd070a2d42d3cda259f](https://github.com/discourse/discourse/commit/fd44510b4303e7f8f0b42bd070a2d42d3cda259f) (`x_refsource_MISC`)

### Affected packages

- `discourse` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+discourse+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.4@nixos-26.05
  - 2026.1.4@nixos-unstable
- `discourseAllPlugins` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+discourseAllPlugins+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.4@nixos-26.05
  - 2026.1.4@nixos-unstable
Affected package maintainers: cc @talyz, @leona-ya

## [CVE-2026-72729](https://nvd.nist.gov/vuln/detail/CVE-2026-72729)

**2.0 LOW** | CVSS:4.0/AV:N/AC:L/AT:P/PR:L/UI:A/VC:L/VI:L/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Active (A)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Active (A)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
- Modified Vulnerable System Impact Availability (MVA): None (N)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
- Modified Subsequent System Impact Integrity (MSI): Negligible (N)
- Modified Subsequent System Impact Availability (MSA): Negligible (N)
- Safety (S): Not Defined (X)
- Automatable (AU): Not Defined (X)
- Recovery (R): Not Defined (X)
- Value Density (V): Not Defined (X)
- Vulnerability Response Effort (RE): Not Defined (X)
- Provider Urgency (U): Not Defined (X)
- Confidentiality Req. (CR): Not Defined (X)
- Integrity Req. (IR): Not Defined (X)
- Availability Req. (AR): Not Defined (X)
- Exploit Maturity (E): Not Defined (X)

**Discourse: Stored XSS in discourse-local-dates plugin**
Discourse is an open-source discussion platform. Prior to 2026.1.6, 2026.5.2, 2026.6.1, and 2026.7.0, the discourse-local-dates plugin rendered crafted local-date format data as HTML on sites with a modified or disabled default Content Security Policy. This issue is fixed in versions 2026.1.6, 2026.5.2, 2026.6.1, and 2026.7.0.

### References

- [https://github.com/discourse/discourse/security/advisories/GHSA-rw96-2xg7-h54g](https://github.com/discourse/discourse/security/advisories/GHSA-rw96-2xg7-h54g) (`x_refsource_CONFIRM`)
- [https://github.com/discourse/discourse/commit/9768f476ed86ea202440cd2b6245af8a4f94ec69](https://github.com/discourse/discourse/commit/9768f476ed86ea202440cd2b6245af8a4f94ec69) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/981ba23d33d2e2d98f6690734116af58f2cea938](https://github.com/discourse/discourse/commit/981ba23d33d2e2d98f6690734116af58f2cea938) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/a7e509bfa1aa6288b447503de6ef798c31a62751](https://github.com/discourse/discourse/commit/a7e509bfa1aa6288b447503de6ef798c31a62751) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/d5d5055fbdf04d5bd72fcaa7e4257fac5adac049](https://github.com/discourse/discourse/commit/d5d5055fbdf04d5bd72fcaa7e4257fac5adac049) (`x_refsource_MISC`)

### Affected packages

- `discourse` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+discourse+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.4@nixos-26.05
  - 2026.1.4@nixos-unstable
- `discourseAllPlugins` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+discourseAllPlugins+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.4@nixos-26.05
  - 2026.1.4@nixos-unstable
Affected package maintainers: cc @talyz, @leona-ya

## [CVE-2026-72730](https://nvd.nist.gov/vuln/detail/CVE-2026-72730)

**8.7 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:R/S:C/C:H/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**Discourse: Stored XSS chat-transcript username unescaped in Rich Text Editor**
Discourse is an open-source discussion platform. Prior to 2026.1.6, 2026.5.2, 2026.6.1, and 2026.7.0, the Rich Text Editor rendered a chat-transcript username as HTML, allowing stored cross-site scripting. This issue is fixed in versions 2026.1.6, 2026.5.2, 2026.6.1, and 2026.7.0.

### References

- [https://github.com/discourse/discourse/security/advisories/GHSA-wg48-qxjc-f459](https://github.com/discourse/discourse/security/advisories/GHSA-wg48-qxjc-f459) (`x_refsource_CONFIRM`)
- [https://github.com/discourse/discourse/commit/32920affe4ad97b461ca2ae2f664c5fefc374baf](https://github.com/discourse/discourse/commit/32920affe4ad97b461ca2ae2f664c5fefc374baf) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/3fb1e8ead0d4f48d2cf55c8110825c7e8a6a45f5](https://github.com/discourse/discourse/commit/3fb1e8ead0d4f48d2cf55c8110825c7e8a6a45f5) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/7eb35d076ab9b6a612e86182336ce9787ce402ea](https://github.com/discourse/discourse/commit/7eb35d076ab9b6a612e86182336ce9787ce402ea) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/9633b8ecaf5a99f0407f5261b9bd1a05f7dac529](https://github.com/discourse/discourse/commit/9633b8ecaf5a99f0407f5261b9bd1a05f7dac529) (`x_refsource_MISC`)

### Affected packages

- `discourse` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+discourse+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.4@nixos-26.05
  - 2026.1.4@nixos-unstable
- `discourseAllPlugins` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+discourseAllPlugins+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.4@nixos-26.05
  - 2026.1.4@nixos-unstable
Affected package maintainers: cc @talyz, @leona-ya

## [CVE-2026-72727](https://nvd.nist.gov/vuln/detail/CVE-2026-72727)

**4.8 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:A/VC:L/VI:L/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Active (A)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Active (A)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
- Modified Vulnerable System Impact Availability (MVA): None (N)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
- Modified Subsequent System Impact Integrity (MSI): Negligible (N)
- Modified Subsequent System Impact Availability (MSA): Negligible (N)
- Safety (S): Not Defined (X)
- Automatable (AU): Not Defined (X)
- Recovery (R): Not Defined (X)
- Value Density (V): Not Defined (X)
- Vulnerability Response Effort (RE): Not Defined (X)
- Provider Urgency (U): Not Defined (X)
- Confidentiality Req. (CR): Not Defined (X)
- Integrity Req. (IR): Not Defined (X)
- Availability Req. (AR): Not Defined (X)
- Exploit Maturity (E): Not Defined (X)

**Discourse: Stored XSS in the moderation review queue**
Discourse is an open-source discussion platform. Prior to 026.1.6, 2026.5.2, 2026.6.1, and 2026.7.0, a low-privileged user could place crafted content in the moderation review queue that executed stored cross-site scripting when a moderator viewed it on a site with a modified or disabled default Content Security Policy. This issue is fixed in versions 2026.1.6, 2026.5.2, 2026.6.1, and 2026.7.0.

### References

- [https://github.com/discourse/discourse/security/advisories/GHSA-pq6q-p5g3-rj54](https://github.com/discourse/discourse/security/advisories/GHSA-pq6q-p5g3-rj54) (`x_refsource_CONFIRM`)

### Affected packages

- `discourse` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+discourse+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.4@nixos-26.05
  - 2026.1.4@nixos-unstable
- `discourseAllPlugins` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+discourseAllPlugins+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.4@nixos-26.05
  - 2026.1.4@nixos-unstable
Affected package maintainers: cc @talyz, @leona-ya

## [CVE-2026-72731](https://nvd.nist.gov/vuln/detail/CVE-2026-72731)

**7.1 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Discourse: Strip SQL comments and use non-recursive parameter interpolation in Data Explorer**
Discourse is an open-source discussion platform. From 2026.1.0-latest until 2026.1.7, 2026.6.2, 2026.7.1, and 2026.8.0-latest.1, anyone able to run a parameterized Data Explorer query, including non-staff members of a group a query is shared with, could craft parameter values that escaped the intended query and executed arbitrary SQL through plugins/discourse-data-explorer/lib/discourse_data_explorer/data_explorer.rb and plugins/discourse-data-explorer/lib/discourse_data_explorer/workflows/sql_action/v1.rb. Recursive parameter interpolation allowed one parameter value to introduce another parameter, and parameter declarations in SQL comments could be used to inject a statement. Queries run in a read-only transaction, so data could not be modified, but any table could be read. This issue is fixed in versions 2026.1.7, 2026.6.2, 2026.7.1, and 2026.8.0-latest.1.

### References

- [https://github.com/discourse/discourse/security/advisories/GHSA-wm63-83xp-59r5](https://github.com/discourse/discourse/security/advisories/GHSA-wm63-83xp-59r5) (`x_refsource_CONFIRM`)
- [https://github.com/discourse/discourse/commit/2bdab888cef561348470dee204a4879d83fbb5c3](https://github.com/discourse/discourse/commit/2bdab888cef561348470dee204a4879d83fbb5c3) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/3dc7f0da7aa18548281152e285244efb1cc8ad0d](https://github.com/discourse/discourse/commit/3dc7f0da7aa18548281152e285244efb1cc8ad0d) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/674ba6fc64184fd7d8e21183c5d8cb22367faa6e](https://github.com/discourse/discourse/commit/674ba6fc64184fd7d8e21183c5d8cb22367faa6e) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/ce9ccf24ec3538172dc8f8199728e08f63e57693](https://github.com/discourse/discourse/commit/ce9ccf24ec3538172dc8f8199728e08f63e57693) (`x_refsource_MISC`)

### Affected packages

- `discourse` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+discourse+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.4@nixos-26.05
  - 2026.1.4@nixos-unstable
- `discourseAllPlugins` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+discourseAllPlugins+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.4@nixos-26.05
  - 2026.1.4@nixos-unstable
Affected package maintainers: cc @talyz, @leona-ya

## [CVE-2026-72722](https://nvd.nist.gov/vuln/detail/CVE-2026-72722)

**4.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Discourse: Duplicate lookup reveals restricted topic titles through canonicalized URLs**
Discourse is an open-source discussion platform. Prior to 2026.1.6, 2026.5.2, 2026.6.1, and 2026.7.0, TopicLink.extract_from, TopicLink.ensure_entry_for, and TopicLink.duplicate_lookup do not consistently enforce Guardian.can_see? checks when processing internal links. An authenticated user can submit links to restricted topics, private messages, or hidden posts and receive canonicalized slugs or titles in the composer_messages duplicate_lookup response even though the targets are not visible to that user. This issue is fixed in versions 2026.1.6, 2026.5.2, 2026.6.1, and 2026.7.0.

### References

- [https://github.com/discourse/discourse/security/advisories/GHSA-4fx9-5m29-83p4](https://github.com/discourse/discourse/security/advisories/GHSA-4fx9-5m29-83p4) (`x_refsource_CONFIRM`)
- [https://github.com/discourse/discourse/pull/42091](https://github.com/discourse/discourse/pull/42091) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/pull/42092](https://github.com/discourse/discourse/pull/42092) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/pull/42093](https://github.com/discourse/discourse/pull/42093) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/pull/42094](https://github.com/discourse/discourse/pull/42094) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/45abd925e46e8be40d2d047bced26628f26e4e31](https://github.com/discourse/discourse/commit/45abd925e46e8be40d2d047bced26628f26e4e31) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/7d7ce546ac86e24a6512b321ace69fc52fe37bf4](https://github.com/discourse/discourse/commit/7d7ce546ac86e24a6512b321ace69fc52fe37bf4) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/836a251d54a1004fb1c463a7d299b933b176191f](https://github.com/discourse/discourse/commit/836a251d54a1004fb1c463a7d299b933b176191f) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/e54ba27eacee0f14f315e510e287e7ac2e4bdb1a](https://github.com/discourse/discourse/commit/e54ba27eacee0f14f315e510e287e7ac2e4bdb1a) (`x_refsource_MISC`)

### Affected packages

- `discourse` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+discourse+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.4@nixos-26.05
  - 2026.1.4@nixos-unstable
- `discourseAllPlugins` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+discourseAllPlugins+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.4@nixos-26.05
  - 2026.1.4@nixos-unstable
Affected package maintainers: cc @talyz, @leona-ya

## [CVE-2026-72732](https://nvd.nist.gov/vuln/detail/CVE-2026-72732)

**4.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Discourse: Templates endpoint exposes hidden tag names**
Discourse is an open-source discussion platform. Prior to 2026.1.6, 2026.5.2, 2026.6.1, and 2026.7.0, the discourse_templates endpoint exposed hidden tag names because DiscourseTemplates::TemplatesSerializer in plugins/discourse-templates/app/serializers/discourse_templates/templates_serializer.rb did not filter tags through the request Guardian. The serializer did not respect tag group permissions, allowing users to see tags they were not permitted to view. This issue is fixed in versions 2026.1.6, 2026.5.2, 2026.6.1, and 2026.7.0.

### References

- [https://github.com/discourse/discourse/security/advisories/GHSA-xrgc-52m8-82hm](https://github.com/discourse/discourse/security/advisories/GHSA-xrgc-52m8-82hm) (`x_refsource_CONFIRM`)
- [https://github.com/discourse/discourse/commit/25e9d55b4c652b8dc1c90f44c40c8f3fec77748c](https://github.com/discourse/discourse/commit/25e9d55b4c652b8dc1c90f44c40c8f3fec77748c) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/c9b431b3b75727f7132ec231142371d203a6124b](https://github.com/discourse/discourse/commit/c9b431b3b75727f7132ec231142371d203a6124b) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/f216f258bd473e6299c6aef7b6130e7db90116c0](https://github.com/discourse/discourse/commit/f216f258bd473e6299c6aef7b6130e7db90116c0) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/f41e71b645eb60cc263e7a1de22251028115abf1](https://github.com/discourse/discourse/commit/f41e71b645eb60cc263e7a1de22251028115abf1) (`x_refsource_MISC`)

### Affected packages

- `discourse` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+discourse+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.4@nixos-26.05
  - 2026.1.4@nixos-unstable
- `discourseAllPlugins` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+discourseAllPlugins+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.4@nixos-26.05
  - 2026.1.4@nixos-unstable
Affected package maintainers: cc @talyz, @leona-ya

## [CVE-2026-72721](https://nvd.nist.gov/vuln/detail/CVE-2026-72721)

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

**Discourse: Onebox Domain Blocklist Bypass via Case-Sensitive Comparison**
Discourse is an open-source discussion platform. Prior to 2026.1.6, 2026.5.2, 2026.6.1, and 2026.7.0, Onebox::DomainChecker.is_blocked? compares hostnames and SiteSetting.blocked_onebox_domains entries case-sensitively, allowing an attacker to bypass configured Onebox domain restrictions by changing character casing in a redirect target hostname. This issue is fixed in versions 2026.1.6, 2026.5.2, 2026.6.1, and 2026.7.0.

### References

- [https://github.com/discourse/discourse/security/advisories/GHSA-3x7x-24rq-h5j6](https://github.com/discourse/discourse/security/advisories/GHSA-3x7x-24rq-h5j6) (`x_refsource_CONFIRM`)
- [https://github.com/discourse/discourse/pull/42091](https://github.com/discourse/discourse/pull/42091) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/pull/42092](https://github.com/discourse/discourse/pull/42092) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/pull/42093](https://github.com/discourse/discourse/pull/42093) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/pull/42094](https://github.com/discourse/discourse/pull/42094) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/a3e10759fef47f03d450649bb51d9e84f4c68b8f](https://github.com/discourse/discourse/commit/a3e10759fef47f03d450649bb51d9e84f4c68b8f) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/c2eb6b0e5597d6f28f4be739b83300bc9c69e3cd](https://github.com/discourse/discourse/commit/c2eb6b0e5597d6f28f4be739b83300bc9c69e3cd) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/caa615c371b1696982ee11ac8f3558f0f8ced584](https://github.com/discourse/discourse/commit/caa615c371b1696982ee11ac8f3558f0f8ced584) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/f503971d311b7b0dfdb751ee8cfd67e8cb99f5c5](https://github.com/discourse/discourse/commit/f503971d311b7b0dfdb751ee8cfd67e8cb99f5c5) (`x_refsource_MISC`)

### Affected packages

- `discourse` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+discourse+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.4@nixos-26.05
  - 2026.1.4@nixos-unstable
- `discourseAllPlugins` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+discourseAllPlugins+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.4@nixos-26.05
  - 2026.1.4@nixos-unstable
Affected package maintainers: cc @talyz, @leona-ya

## [CVE-2026-72728](https://nvd.nist.gov/vuln/detail/CVE-2026-72728)

**6.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:L/I:L/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): Low (L)

**Discourse: Onebox iframe origin allowlist enforces URL authority boundary**
Discourse is an open-source discussion platform. Prior to 2026.1.7, an authenticated user could submit specially formed URLs that bypassed the Onebox allowlist and embedded malicious content in a site. This issue is fixed in versions 2026.1.7, 2026.6.2, 2026.7.1, and 2026.8.0-latest.1.

### References

- [https://github.com/discourse/discourse/security/advisories/GHSA-qp9j-3v7r-wrvr](https://github.com/discourse/discourse/security/advisories/GHSA-qp9j-3v7r-wrvr) (`x_refsource_CONFIRM`)
- [https://github.com/discourse/discourse/commit/92eec47e8b477cb8b4ccdb237e26dc1ba8f8b76b](https://github.com/discourse/discourse/commit/92eec47e8b477cb8b4ccdb237e26dc1ba8f8b76b) (`x_refsource_MISC`)

### Affected packages

- `discourse` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+discourse+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.4@nixos-26.05
  - 2026.1.4@nixos-unstable
- `discourseAllPlugins` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+discourseAllPlugins+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.4@nixos-26.05
  - 2026.1.4@nixos-unstable
Affected package maintainers: cc @talyz, @leona-ya

## [CVE-2026-72723](https://nvd.nist.gov/vuln/detail/CVE-2026-72723)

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

**Discourse: Anonymous sidebar serialization exposes descriptions of category-restricted tags**
Discourse is an open-source discussion platform. Prior to 2026.1.6, 2026.5.2, 2026.6.1, and 2026.7.0, SiteSerializer.anonymous_default_navigation_menu_tags serializes tags from SiteSetting.default_navigation_menu_tags without applying DiscourseTagging.filter_visible for the anonymous viewer. An unauthenticated user can retrieve restricted tag names and descriptions through /site.json when those tags are limited by inaccessible categories, category tag groups, or tag-group permissions. This issue is fixed in versions 2026.1.6, 2026.5.2, 2026.6.1, and 2026.7.0.

### References

- [https://github.com/discourse/discourse/security/advisories/GHSA-4p6q-h74v-5j7p](https://github.com/discourse/discourse/security/advisories/GHSA-4p6q-h74v-5j7p) (`x_refsource_CONFIRM`)
- [https://github.com/discourse/discourse/pull/42091](https://github.com/discourse/discourse/pull/42091) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/pull/42092](https://github.com/discourse/discourse/pull/42092) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/pull/42093](https://github.com/discourse/discourse/pull/42093) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/pull/42094](https://github.com/discourse/discourse/pull/42094) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/0248e9ca82d0493037a9ca04d73904ccfad795f9](https://github.com/discourse/discourse/commit/0248e9ca82d0493037a9ca04d73904ccfad795f9) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/03444ddb74d535dda557350f4c5800a6ec2669d7](https://github.com/discourse/discourse/commit/03444ddb74d535dda557350f4c5800a6ec2669d7) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/900f51c147913f667e64484c2f2dd48c723314ac](https://github.com/discourse/discourse/commit/900f51c147913f667e64484c2f2dd48c723314ac) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/da84c677213cac3b024e753f180f45472b89efde](https://github.com/discourse/discourse/commit/da84c677213cac3b024e753f180f45472b89efde) (`x_refsource_MISC`)

### Affected packages

- `discourse` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+discourse+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.4@nixos-26.05
  - 2026.1.4@nixos-unstable
- `discourseAllPlugins` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+discourseAllPlugins+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.4@nixos-26.05
  - 2026.1.4@nixos-unstable
Affected package maintainers: cc @talyz, @leona-ya

## [CVE-2026-72720](https://nvd.nist.gov/vuln/detail/CVE-2026-72720)

**6.4 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:C/C:L/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Discourse: HTML injection in PrettyText.format_for_email from cooked-attribute reparsing**
Discourse is an open-source discussion platform. Prior to 2026.1.7, 2026.6.2, 2026.7.1, and 2026.8.0-latest.1, Discourse has HTML injection in PrettyText.format_for_email because cooked attribute values are reparsed as markup. Crafted Vimeo iframe sources, secure-upload URLs or dimensions, and hashtag data-slug values can cause decoded attribute text to be reinterpreted as HTML. The vulnerable conversion also fails to strictly validate the Vimeo iframe host and path, allowing non-Vimeo allowlisted iframes to be converted. This issue is fixed in versions 2026.1.7, 2026.6.2, 2026.7.1, and 2026.8.0-latest.1.

### References

- [https://github.com/discourse/discourse/security/advisories/GHSA-3q6f-6gm9-m35v](https://github.com/discourse/discourse/security/advisories/GHSA-3q6f-6gm9-m35v) (`x_refsource_CONFIRM`)
- [https://github.com/discourse/discourse/pull/42244](https://github.com/discourse/discourse/pull/42244) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/pull/42245](https://github.com/discourse/discourse/pull/42245) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/pull/42246](https://github.com/discourse/discourse/pull/42246) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/pull/42247](https://github.com/discourse/discourse/pull/42247) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/234ee88a5b9b53bf938c53351eab20130323485f](https://github.com/discourse/discourse/commit/234ee88a5b9b53bf938c53351eab20130323485f) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/4b639a52f47fb3d46093bece9df147e4e9517a11](https://github.com/discourse/discourse/commit/4b639a52f47fb3d46093bece9df147e4e9517a11) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/a5d3b112d598242c1d1803d5a77bf98d5fdabd75](https://github.com/discourse/discourse/commit/a5d3b112d598242c1d1803d5a77bf98d5fdabd75) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/b25a074b165253e01fc4c8911b980fc68338ea16](https://github.com/discourse/discourse/commit/b25a074b165253e01fc4c8911b980fc68338ea16) (`x_refsource_MISC`)

### Affected packages

- `discourse` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+discourse+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.4@nixos-26.05
  - 2026.1.4@nixos-unstable
- `discourseAllPlugins` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+discourseAllPlugins+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.4@nixos-26.05
  - 2026.1.4@nixos-unstable
Affected package maintainers: cc @talyz, @leona-ya

## [CVE-2026-72724](https://nvd.nist.gov/vuln/detail/CVE-2026-72724)

**4.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Discourse: Private Chat Threat Message Disclosure via Chat Onebox Channel/Threat ID Mismatch**
Discourse is an open-source discussion platform. Prior to 2026.1.6, 2026.5.2, 2026.6.1, and 2026.7.0, plugins/chat/lib/chat/onebox_handler.rb resolves Chat::Thread by route thread_id independently of the route channel_id before checking whether the user can preview the selected chat channel. An authenticated user can pair a public channel ID with a private thread ID in a /onebox.json request and obtain private thread message content. This issue is fixed in versions 2026.1.6, 2026.5.2, 2026.6.1, and 2026.7.0.

### References

- [https://github.com/discourse/discourse/security/advisories/GHSA-8g98-fvfc-9w48](https://github.com/discourse/discourse/security/advisories/GHSA-8g98-fvfc-9w48) (`x_refsource_CONFIRM`)
- [https://github.com/discourse/discourse/pull/42091](https://github.com/discourse/discourse/pull/42091) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/pull/42092](https://github.com/discourse/discourse/pull/42092) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/pull/42093](https://github.com/discourse/discourse/pull/42093) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/pull/42094](https://github.com/discourse/discourse/pull/42094) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/1276d7032af8803956c74ae87ccfd976938dcd75](https://github.com/discourse/discourse/commit/1276d7032af8803956c74ae87ccfd976938dcd75) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/45ab6d54076de9ca4965888974d4416d5b48e83c](https://github.com/discourse/discourse/commit/45ab6d54076de9ca4965888974d4416d5b48e83c) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/49efe1d7f098f2ce7301908815a211cc9248270f](https://github.com/discourse/discourse/commit/49efe1d7f098f2ce7301908815a211cc9248270f) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/dc54846f0754799591717b6018343e49524e41ce](https://github.com/discourse/discourse/commit/dc54846f0754799591717b6018343e49524e41ce) (`x_refsource_MISC`)

### Affected packages

- `discourse` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+discourse+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.4@nixos-26.05
  - 2026.1.4@nixos-unstable
- `discourseAllPlugins` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+discourseAllPlugins+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.4@nixos-26.05
  - 2026.1.4@nixos-unstable
Affected package maintainers: cc @talyz, @leona-ya

## [CVE-2026-72726](https://nvd.nist.gov/vuln/detail/CVE-2026-72726)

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

**Discourse: Unauthorized eavesdropping on private AI bot conversations.**
Discourse is an open-source discussion platform. Prior to 2026.1.6, 2026.5.2, 2026.6.1, and 2026.7.0, an authenticated user could eavesdrop on private AI bot conversations through the AI bot reply stream. The issue is fixed in 2026.1.6, 2026.5.2, 2026.6.1, and 2026.7.0.

### References

- [https://github.com/discourse/discourse/security/advisories/GHSA-gw88-2jw8-jf2h](https://github.com/discourse/discourse/security/advisories/GHSA-gw88-2jw8-jf2h) (`x_refsource_CONFIRM`)
- [https://github.com/discourse/discourse/commit/01faa889830f56e02fba2f6c1731811d319c5e81](https://github.com/discourse/discourse/commit/01faa889830f56e02fba2f6c1731811d319c5e81) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/1fb2026eb8004dfeb12553014cc534dfd8083fbc](https://github.com/discourse/discourse/commit/1fb2026eb8004dfeb12553014cc534dfd8083fbc) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/9247666f8359f3cf214b8aea3d396e8a8237ed38](https://github.com/discourse/discourse/commit/9247666f8359f3cf214b8aea3d396e8a8237ed38) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/b56b98232aa4dad4a30500a65e31db0c9080c8f5](https://github.com/discourse/discourse/commit/b56b98232aa4dad4a30500a65e31db0c9080c8f5) (`x_refsource_MISC`)

### Affected packages

- `discourse` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+discourse+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.4@nixos-26.05
  - 2026.1.4@nixos-unstable
- `discourseAllPlugins` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+discourseAllPlugins+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.4@nixos-26.05
  - 2026.1.4@nixos-unstable
Affected package maintainers: cc @talyz, @leona-ya

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/551388
