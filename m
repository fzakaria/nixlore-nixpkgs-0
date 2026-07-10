From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: discourse: security issues < 2026.1.5
Date: Fri, 10 Jul 2026 11:01:54 +0000
Message-ID: <540283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540283
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2129)

## [CVE-2026-59828](https://nvd.nist.gov/vuln/detail/CVE-2026-59828)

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

**Discourse: Hidden post revisions leak through adjacent visible diffs**
Discourse is an open-source discussion platform. Prior to 2026.6.0, 2026.5.1, 2026.4.2, and 2026.1.5, post revisions that should be hidden from regular users could be leaked through visible diffs on adjacent revisions serialized by PostRevisionSerializer. This issue is fixed in versions 2026.6.0, 2026.5.1, 2026.4.2, and 2026.1.5.

### References

- [https://github.com/discourse/discourse/security/advisories/GHSA-q456-4f8q-42vx](https://github.com/discourse/discourse/security/advisories/GHSA-q456-4f8q-42vx) (`x_refsource_CONFIRM`)
- [https://github.com/discourse/discourse/commit/1f26c1163ce87a2abbd1d01780ab1b5fb16e75f6](https://github.com/discourse/discourse/commit/1f26c1163ce87a2abbd1d01780ab1b5fb16e75f6) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/8b773332b0f937dfcd894ed56d56fc5a81578d9d](https://github.com/discourse/discourse/commit/8b773332b0f937dfcd894ed56d56fc5a81578d9d) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/8d36da1b68c906592abde3f2e94d505cdf097435](https://github.com/discourse/discourse/commit/8d36da1b68c906592abde3f2e94d505cdf097435) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/d58988d46bb1019bfa8b8330ae81a1a134e08511](https://github.com/discourse/discourse/commit/d58988d46bb1019bfa8b8330ae81a1a134e08511) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/releases/tag/v2026.1.5](https://github.com/discourse/discourse/releases/tag/v2026.1.5) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/releases/tag/v2026.4.2](https://github.com/discourse/discourse/releases/tag/v2026.4.2) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/releases/tag/v2026.5.1](https://github.com/discourse/discourse/releases/tag/v2026.5.1) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/releases/tag/v2026.6.0](https://github.com/discourse/discourse/releases/tag/v2026.6.0) (`x_refsource_MISC`)

### Affected packages

- `discourse` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+discourse+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.4@nixos-26.05
  - 2026.1.4@nixos-unstable
- `discourseAllPlugins` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+discourseAllPlugins+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.4@nixos-26.05
  - 2026.1.4@nixos-unstable
Affected package maintainers: cc @talyz, @leona-ya

## [CVE-2026-44787](https://nvd.nist.gov/vuln/detail/CVE-2026-44787)

**8.2 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Discourse: Signup-time primary_group_id assignment grants whisperer access**
Discourse is an open-source discussion platform. Prior to 2026.6.0, 2026.5.1, 2026.4.2, and 2026.1.5, the signup flow could allow newly registered users to set primary_group_id and gain whisper-group privileges without legitimate group membership on sites with whispers_allowed_groups configured. This issue is fixed in versions 2026.6.0, 2026.5.1, 2026.4.2, and 2026.1.5.

### References

- [https://github.com/discourse/discourse/security/advisories/GHSA-vmwq-jvxx-jwfx](https://github.com/discourse/discourse/security/advisories/GHSA-vmwq-jvxx-jwfx) (`x_refsource_CONFIRM`)
- [https://github.com/discourse/discourse/commit/012796ac28c85b30aa233c5ef042fc66efff8126](https://github.com/discourse/discourse/commit/012796ac28c85b30aa233c5ef042fc66efff8126) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/0f50a07a6ef4b33f3f826ce6d7bf6d7bd16912d8](https://github.com/discourse/discourse/commit/0f50a07a6ef4b33f3f826ce6d7bf6d7bd16912d8) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/5418e3027dba109e27a4796463686d61e190ac29](https://github.com/discourse/discourse/commit/5418e3027dba109e27a4796463686d61e190ac29) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/6fc7e6cf04422fc3f9d1c99134803071e983ff0a](https://github.com/discourse/discourse/commit/6fc7e6cf04422fc3f9d1c99134803071e983ff0a) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/releases/tag/v2026.1.5](https://github.com/discourse/discourse/releases/tag/v2026.1.5) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/releases/tag/v2026.4.2](https://github.com/discourse/discourse/releases/tag/v2026.4.2) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/releases/tag/v2026.5.1](https://github.com/discourse/discourse/releases/tag/v2026.5.1) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/releases/tag/v2026.6.0](https://github.com/discourse/discourse/releases/tag/v2026.6.0) (`x_refsource_MISC`)

### Affected packages

- `discourse` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+discourse+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.4@nixos-26.05
  - 2026.1.4@nixos-unstable
- `discourseAllPlugins` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+discourseAllPlugins+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.4@nixos-26.05
  - 2026.1.4@nixos-unstable
Affected package maintainers: cc @talyz, @leona-ya

## [CVE-2026-53963](https://nvd.nist.gov/vuln/detail/CVE-2026-53963)

**7.3 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:R/S:U/C:H/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**Discourse: Stored-XSS in 2FA delete confirmation modal**
Discourse is an open-source discussion platform. Prior to 2026.6.0, 2026.5.1, 2026.4.2, and 2026.1.5, a malicious second factor name on an attacker-controlled account was not escaped in the delete confirmation dialog, allowing stored cross-site scripting when an administrator impersonated that account. This issue is fixed in versions 2026.6.0, 2026.5.1, 2026.4.2, and 2026.1.5.

### References

- [https://github.com/discourse/discourse/security/advisories/GHSA-wg5x-7f23-m3r5](https://github.com/discourse/discourse/security/advisories/GHSA-wg5x-7f23-m3r5) (`x_refsource_CONFIRM`)
- [https://github.com/discourse/discourse/commit/40de62cddadc65c328a1028ab999f3fa94adbfed](https://github.com/discourse/discourse/commit/40de62cddadc65c328a1028ab999f3fa94adbfed) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/529e17d4d570a48972e7cf64720e5dd1fdf23ca8](https://github.com/discourse/discourse/commit/529e17d4d570a48972e7cf64720e5dd1fdf23ca8) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/d92973e51a46cf6dd20c71e6068e6769b67eea5b](https://github.com/discourse/discourse/commit/d92973e51a46cf6dd20c71e6068e6769b67eea5b) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/daea5214d833eacbdd3b1a78d99eb14e9cabd915](https://github.com/discourse/discourse/commit/daea5214d833eacbdd3b1a78d99eb14e9cabd915) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/releases/tag/v2026.1.5](https://github.com/discourse/discourse/releases/tag/v2026.1.5) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/releases/tag/v2026.4.2](https://github.com/discourse/discourse/releases/tag/v2026.4.2) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/releases/tag/v2026.5.1](https://github.com/discourse/discourse/releases/tag/v2026.5.1) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/releases/tag/v2026.6.0](https://github.com/discourse/discourse/releases/tag/v2026.6.0) (`x_refsource_MISC`)

### Affected packages

- `discourse` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+discourse+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.4@nixos-26.05
  - 2026.1.4@nixos-unstable
- `discourseAllPlugins` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+discourseAllPlugins+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.4@nixos-26.05
  - 2026.1.4@nixos-unstable
Affected package maintainers: cc @talyz, @leona-ya

## [CVE-2026-53961](https://nvd.nist.gov/vuln/detail/CVE-2026-53961)

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:L/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): Low (L)

**Discourse: Forged AWS SNS bounce notifications can disable a targeted user's email (missing TopicArn binding)**
Discourse is an open-source discussion platform. Prior to 2026.6.0, 2026.5.1, 2026.4.2, and 2026.1.5, the AWS SES bounce webhook at POST /webhooks/aws verified that SNS messages were signed by Amazon but did not bind them to trusted TopicArn values, allowing any AWS account holder to publish validly signed forged Bounce notifications that revoke a targeted user email. This issue is fixed in versions 2026.6.0, 2026.5.1, 2026.4.2, and 2026.1.5.

### References

- [https://github.com/discourse/discourse/security/advisories/GHSA-8f9m-v436-wr3x](https://github.com/discourse/discourse/security/advisories/GHSA-8f9m-v436-wr3x) (`x_refsource_CONFIRM`)
- [https://github.com/discourse/discourse/commit/3a3d315a85ef3c6aabfc7e7bb38702059784f06b](https://github.com/discourse/discourse/commit/3a3d315a85ef3c6aabfc7e7bb38702059784f06b) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/61f12e13aa1b760f81d5ff60f12e3a7e77434b94](https://github.com/discourse/discourse/commit/61f12e13aa1b760f81d5ff60f12e3a7e77434b94) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/958f0cd831d65a49ec75f05343ca2c167679f0ea](https://github.com/discourse/discourse/commit/958f0cd831d65a49ec75f05343ca2c167679f0ea) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/aea35190791261bab258ebab05da279e78cdd0e6](https://github.com/discourse/discourse/commit/aea35190791261bab258ebab05da279e78cdd0e6) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/releases/tag/v2026.1.5](https://github.com/discourse/discourse/releases/tag/v2026.1.5) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/releases/tag/v2026.4.2](https://github.com/discourse/discourse/releases/tag/v2026.4.2) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/releases/tag/v2026.5.1](https://github.com/discourse/discourse/releases/tag/v2026.5.1) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/releases/tag/v2026.6.0](https://github.com/discourse/discourse/releases/tag/v2026.6.0) (`x_refsource_MISC`)

### Affected packages

- `discourse` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+discourse+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.4@nixos-26.05
  - 2026.1.4@nixos-unstable
- `discourseAllPlugins` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+discourseAllPlugins+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.4@nixos-26.05
  - 2026.1.4@nixos-unstable
Affected package maintainers: cc @talyz, @leona-ya

## [CVE-2026-45780](https://nvd.nist.gov/vuln/detail/CVE-2026-45780)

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

**Discourse: Private event sample invitees are serialized to non-invited event viewers**
Discourse is an open-source discussion platform. Prior to 2026.6.0, 2026.5.1, 2026.4.2, and 2026.1.5, EventSerializer could expose invited group names, sample invitees, and attendance statistics to users who could view the topic but were not entitled to view the private event invitee list. This issue is fixed in versions 2026.6.0, 2026.5.1, 2026.4.2, and 2026.1.5.

### References

- [https://github.com/discourse/discourse/security/advisories/GHSA-22v7-6wgj-g9f7](https://github.com/discourse/discourse/security/advisories/GHSA-22v7-6wgj-g9f7) (`x_refsource_CONFIRM`)
- [https://github.com/discourse/discourse/commit/37969503f20369eb1712b7b88daedcfb4f63f5f1](https://github.com/discourse/discourse/commit/37969503f20369eb1712b7b88daedcfb4f63f5f1) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/4d46638041b5f3d1e1f7f6f6f19c1df3bd65a586](https://github.com/discourse/discourse/commit/4d46638041b5f3d1e1f7f6f6f19c1df3bd65a586) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/6457ab71f36a2d1440fe96af0a2593897844b023](https://github.com/discourse/discourse/commit/6457ab71f36a2d1440fe96af0a2593897844b023) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/7deb4b6963442569357b41e61febe37594e5e730](https://github.com/discourse/discourse/commit/7deb4b6963442569357b41e61febe37594e5e730) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/releases/tag/v2026.1.5](https://github.com/discourse/discourse/releases/tag/v2026.1.5) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/releases/tag/v2026.4.2](https://github.com/discourse/discourse/releases/tag/v2026.4.2) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/releases/tag/v2026.5.1](https://github.com/discourse/discourse/releases/tag/v2026.5.1) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/releases/tag/v2026.6.0](https://github.com/discourse/discourse/releases/tag/v2026.6.0) (`x_refsource_MISC`)

### Affected packages

- `discourse` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+discourse+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.4@nixos-26.05
  - 2026.1.4@nixos-unstable
- `discourseAllPlugins` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+discourseAllPlugins+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.4@nixos-26.05
  - 2026.1.4@nixos-unstable
Affected package maintainers: cc @talyz, @leona-ya

## [CVE-2026-55420](https://nvd.nist.gov/vuln/detail/CVE-2026-55420)

**7.5 HIGH** | CVSS:3.1/AV:N/AC:H/PR:L/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Discourse: Remote code execution via pdf uploads**
Discourse is an open-source discussion platform. Prior to 2026.6.0, 2026.5.1, 2026.4.2, and 2026.1.5, under certain non-default configurations, processing of PDF uploads could be exploited to obtain RCE on the server. This issue is patched in 2026.6.0, 2026.5.1, 2026.4.2, and 2026.1.5.

### References

- [https://github.com/discourse/discourse/security/advisories/GHSA-7wq5-jgww-5rw3](https://github.com/discourse/discourse/security/advisories/GHSA-7wq5-jgww-5rw3) (`x_refsource_CONFIRM`)
- [https://github.com/discourse/discourse/commit/ca5a7e06167561928556afa2f237d67e459c6914](https://github.com/discourse/discourse/commit/ca5a7e06167561928556afa2f237d67e459c6914) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/releases/tag/v2026.1.5](https://github.com/discourse/discourse/releases/tag/v2026.1.5) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/releases/tag/v2026.4.2](https://github.com/discourse/discourse/releases/tag/v2026.4.2) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/releases/tag/v2026.5.1](https://github.com/discourse/discourse/releases/tag/v2026.5.1) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/releases/tag/v2026.6.0](https://github.com/discourse/discourse/releases/tag/v2026.6.0) (`x_refsource_MISC`)

### Affected packages

- `discourse` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+discourse+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.4@nixos-26.05
  - 2026.1.4@nixos-unstable
- `discourseAllPlugins` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+discourseAllPlugins+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.4@nixos-26.05
  - 2026.1.4@nixos-unstable
Affected package maintainers: cc @talyz, @leona-ya

## [CVE-2026-45788](https://nvd.nist.gov/vuln/detail/CVE-2026-45788)

**6.3 MEDIUM** | CVSS:4.0/AV:N/AC:H/AT:P/PR:N/UI:N/VC:L/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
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

**Discourse: Secure uploads exposed by hotlinked image copying**
Discourse is an open-source discussion platform. Prior to 2026.6.0, 2026.5.1, 2026.4.2, and 2026.1.5, secure uploads could be exposed by pull_hotlinked_images when an attacker knew the secured upload URL and the secure_uploads site setting was enabled. This issue is fixed in versions 2026.6.0, 2026.5.1, 2026.4.2, and 2026.1.5.

### References

- [https://github.com/discourse/discourse/security/advisories/GHSA-3876-w96v-8v38](https://github.com/discourse/discourse/security/advisories/GHSA-3876-w96v-8v38) (`x_refsource_CONFIRM`)
- [https://github.com/discourse/discourse/commit/5807c426880eadf248006e851604fc9284327ce5](https://github.com/discourse/discourse/commit/5807c426880eadf248006e851604fc9284327ce5) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/8b4a959b251a856a9c911fb9f2ac34fbc31a7471](https://github.com/discourse/discourse/commit/8b4a959b251a856a9c911fb9f2ac34fbc31a7471) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/eff53af26367ae0dcb3a426954d233e8c7449f95](https://github.com/discourse/discourse/commit/eff53af26367ae0dcb3a426954d233e8c7449f95) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/fa74e0dec7341a858ab83a1977fa52629bced1aa](https://github.com/discourse/discourse/commit/fa74e0dec7341a858ab83a1977fa52629bced1aa) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/releases/tag/v2026.1.5](https://github.com/discourse/discourse/releases/tag/v2026.1.5) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/releases/tag/v2026.4.2](https://github.com/discourse/discourse/releases/tag/v2026.4.2) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/releases/tag/v2026.5.1](https://github.com/discourse/discourse/releases/tag/v2026.5.1) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/releases/tag/v2026.6.0](https://github.com/discourse/discourse/releases/tag/v2026.6.0) (`x_refsource_MISC`)

### Affected packages

- `discourse` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+discourse+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.4@nixos-26.05
  - 2026.1.4@nixos-unstable
- `discourseAllPlugins` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+discourseAllPlugins+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.4@nixos-26.05
  - 2026.1.4@nixos-unstable
Affected package maintainers: cc @talyz, @leona-ya

## [CVE-2026-46413](https://nvd.nist.gov/vuln/detail/CVE-2026-46413)

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:N/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**Discourse: Regular users can route multipart uploads into the admin backup store**
Discourse is an open-source discussion platform. Prior to 2026.6.0, 2026.5.1, 2026.4.2, and 2026.1.5, regular users could route direct S3 multipart uploads through ExternalUploadManager into the admin backup store. This issue is fixed in versions 2026.6.0, 2026.5.1, 2026.4.2, and 2026.1.5.

### References

- [https://github.com/discourse/discourse/security/advisories/GHSA-3mvf-q9rg-w6m7](https://github.com/discourse/discourse/security/advisories/GHSA-3mvf-q9rg-w6m7) (`x_refsource_CONFIRM`)
- [https://github.com/discourse/discourse/commit/1f1ded8dd361d81786bff17b35e1138d6ee299c0](https://github.com/discourse/discourse/commit/1f1ded8dd361d81786bff17b35e1138d6ee299c0) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/7ddde266617b452152c1bf5f903f6c07be38fc40](https://github.com/discourse/discourse/commit/7ddde266617b452152c1bf5f903f6c07be38fc40) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/a53df26dcf7e50ce2b20bfd5454a0c9d44b8fc7d](https://github.com/discourse/discourse/commit/a53df26dcf7e50ce2b20bfd5454a0c9d44b8fc7d) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/abaa664c5df84026efb2ca264ba0f5586c3f2b01](https://github.com/discourse/discourse/commit/abaa664c5df84026efb2ca264ba0f5586c3f2b01) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/releases/tag/v2026.1.5](https://github.com/discourse/discourse/releases/tag/v2026.1.5) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/releases/tag/v2026.4.2](https://github.com/discourse/discourse/releases/tag/v2026.4.2) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/releases/tag/v2026.5.1](https://github.com/discourse/discourse/releases/tag/v2026.5.1) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/releases/tag/v2026.6.0](https://github.com/discourse/discourse/releases/tag/v2026.6.0) (`x_refsource_MISC`)

### Affected packages

- `discourse` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+discourse+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.4@nixos-26.05
  - 2026.1.4@nixos-unstable
- `discourseAllPlugins` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+discourseAllPlugins+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.4@nixos-26.05
  - 2026.1.4@nixos-unstable
Affected package maintainers: cc @talyz, @leona-ya

## [CVE-2026-49256](https://nvd.nist.gov/vuln/detail/CVE-2026-49256)

**6.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:P/PR:N/UI:N/VC:L/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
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

**Discourse: Hidden tag names leaked via category serializers**
Discourse is an open-source discussion platform. Prior to 2026.6.0, 2026.5.1, 2026.4.2, and 2026.1.5, restricted tag and tag-group names attached to publicly readable categories as allowed_tags, allowed_tag_groups, or required tag groups could leak to anonymous and unauthorized users through category and group endpoints. This issue is fixed in versions 2026.6.0, 2026.5.1, 2026.4.2, and 2026.1.5.

### References

- [https://github.com/discourse/discourse/security/advisories/GHSA-mwp7-572g-6qpx](https://github.com/discourse/discourse/security/advisories/GHSA-mwp7-572g-6qpx) (`x_refsource_CONFIRM`)
- [https://github.com/discourse/discourse/releases/tag/v2026.1.5](https://github.com/discourse/discourse/releases/tag/v2026.1.5) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/releases/tag/v2026.4.2](https://github.com/discourse/discourse/releases/tag/v2026.4.2) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/releases/tag/v2026.5.1](https://github.com/discourse/discourse/releases/tag/v2026.5.1) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/releases/tag/v2026.6.0](https://github.com/discourse/discourse/releases/tag/v2026.6.0) (`x_refsource_MISC`)

### Affected packages

- `discourse` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+discourse+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.4@nixos-26.05
  - 2026.1.4@nixos-unstable
- `discourseAllPlugins` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+discourseAllPlugins+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.4@nixos-26.05
  - 2026.1.4@nixos-unstable
Affected package maintainers: cc @talyz, @leona-ya

## [CVE-2026-53962](https://nvd.nist.gov/vuln/detail/CVE-2026-53962)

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

**Discourse: Insufficient SVG sanitization logic**
Discourse is an open-source discussion platform. Prior to 2026.6.0, 2026.5.1, 2026.4.2, and 2026.1.5, insufficient SVG sanitization in upload and user avatar handling could lead to cross-site scripting when a user visited specific URLs that are not normally part of community browsing. This issue is fixed in versions 2026.6.0, 2026.5.1, 2026.4.2, and 2026.1.5.

### References

- [https://github.com/discourse/discourse/security/advisories/GHSA-jmcf-3367-78vv](https://github.com/discourse/discourse/security/advisories/GHSA-jmcf-3367-78vv) (`x_refsource_CONFIRM`)
- [https://github.com/discourse/discourse/commit/3ee8343cd7f00d59d8513bee0a12e02d50bfc358](https://github.com/discourse/discourse/commit/3ee8343cd7f00d59d8513bee0a12e02d50bfc358) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/810c2715799fd08b06fd6ffc664d9562fe9ea6ff](https://github.com/discourse/discourse/commit/810c2715799fd08b06fd6ffc664d9562fe9ea6ff) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/92a699d89b84685b6fdd63cd0d0e371793c69dad](https://github.com/discourse/discourse/commit/92a699d89b84685b6fdd63cd0d0e371793c69dad) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/b8ceb49f4ba52257be30eb3c2ce51a5bf03be5fe](https://github.com/discourse/discourse/commit/b8ceb49f4ba52257be30eb3c2ce51a5bf03be5fe) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/releases/tag/v2026.1.5](https://github.com/discourse/discourse/releases/tag/v2026.1.5) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/releases/tag/v2026.4.2](https://github.com/discourse/discourse/releases/tag/v2026.4.2) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/releases/tag/v2026.5.1](https://github.com/discourse/discourse/releases/tag/v2026.5.1) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/releases/tag/v2026.6.0](https://github.com/discourse/discourse/releases/tag/v2026.6.0) (`x_refsource_MISC`)

### Affected packages

- `discourse` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+discourse+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.4@nixos-26.05
  - 2026.1.4@nixos-unstable
- `discourseAllPlugins` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+discourseAllPlugins+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.4@nixos-26.05
  - 2026.1.4@nixos-unstable
Affected package maintainers: cc @talyz, @leona-ya

## [CVE-2026-55424](https://nvd.nist.gov/vuln/detail/CVE-2026-55424)

**7.4 HIGH** | CVSS:4.0/AV:N/AC:L/AT:P/PR:L/UI:P/VC:H/VI:H/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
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

**Discourse: Topic featured link susceptible to stored XSS**
Discourse is an open-source discussion platform. Prior to 2026.6.0, 2026.5.1, 2026.4.2, and 2026.1.5, a topic "featured link" was not sufficiently normalized and escaped before being rendered in the topic list, allowing a user who can set a featured link to inject JavaScript when default Content Security Policy protections were modified or disabled. This issue is fixed in versions 2026.6.0, 2026.5.1, 2026.4.2, and 2026.1.5.

### References

- [https://github.com/discourse/discourse/security/advisories/GHSA-695w-7fv8-mxg3](https://github.com/discourse/discourse/security/advisories/GHSA-695w-7fv8-mxg3) (`x_refsource_CONFIRM`)
- [https://github.com/discourse/discourse/commit/1bce8881e4253d9bbab56f011a12ef899b926b59](https://github.com/discourse/discourse/commit/1bce8881e4253d9bbab56f011a12ef899b926b59) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/6679d9a5083488bae10c2adbb345c481c583242c](https://github.com/discourse/discourse/commit/6679d9a5083488bae10c2adbb345c481c583242c) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/6828aee9b15c2655d63b515ac919830bd540ff83](https://github.com/discourse/discourse/commit/6828aee9b15c2655d63b515ac919830bd540ff83) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/c9b9405f5bd0bf0269e505e28e3aad388d7657c5](https://github.com/discourse/discourse/commit/c9b9405f5bd0bf0269e505e28e3aad388d7657c5) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/releases/tag/v2026.1.5](https://github.com/discourse/discourse/releases/tag/v2026.1.5) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/releases/tag/v2026.4.2](https://github.com/discourse/discourse/releases/tag/v2026.4.2) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/releases/tag/v2026.5.1](https://github.com/discourse/discourse/releases/tag/v2026.5.1) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/releases/tag/v2026.6.0](https://github.com/discourse/discourse/releases/tag/v2026.6.0) (`x_refsource_MISC`)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/540283
