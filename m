From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: authentik: security issues < 2026.5.7
Date: Fri, 25 Sep 2026 09:41:18 +0000
Message-ID: <566780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/566780
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2748)

## [CVE-2026-94606](https://nvd.nist.gov/vuln/detail/CVE-2026-94606)

**8.9 HIGH** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:C/C:H/I:H/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): Low (L)

**authentik: MFA Bypass via State Confusion / Parameter Injection in AuthenticatorEmailStage**
authentik is an open-source identity provider. Prior to 2026.2.7, 2026.5.7, and 2026.8.2, authentik email authenticator enrollment during an authentication or enrollment flow accepts a recipient address supplied in the setup request instead of using the address already established by the flow. An actor who knows a target user's password can substitute an attacker-controlled address, receive the one-time code, and finish enrolling the factor as the target. The target must not have enrolled the email factor already. Successful enrollment gives the actor a session as the target and access to single sign-on applications behind the account. Other authenticator types are not affected. This issue is fixed in versions 2026.2.7, 2026.5.7, and 2026.8.2.

### References

- [https://github.com/goauthentik/authentik/security/advisories/GHSA-qgqp-xh8r-v73r](https://github.com/goauthentik/authentik/security/advisories/GHSA-qgqp-xh8r-v73r) (`x_refsource_CONFIRM`)
- [https://github.com/goauthentik/authentik/pull/25958](https://github.com/goauthentik/authentik/pull/25958) (`x_refsource_MISC`)
- [https://github.com/goauthentik/authentik/pull/25963](https://github.com/goauthentik/authentik/pull/25963) (`x_refsource_MISC`)
- [https://github.com/goauthentik/authentik/pull/25968](https://github.com/goauthentik/authentik/pull/25968) (`x_refsource_MISC`)
- [https://github.com/goauthentik/authentik/pull/25973](https://github.com/goauthentik/authentik/pull/25973) (`x_refsource_MISC`)
- [https://github.com/goauthentik/authentik/commit/01d4349f2aaa9beda532f92e2a251a17fefee9b3](https://github.com/goauthentik/authentik/commit/01d4349f2aaa9beda532f92e2a251a17fefee9b3) (`x_refsource_MISC`)
- [https://github.com/goauthentik/authentik/commit/1fcf9868133e5d05e266edbc1f6f3ee972baa3f9](https://github.com/goauthentik/authentik/commit/1fcf9868133e5d05e266edbc1f6f3ee972baa3f9) (`x_refsource_MISC`)
- [https://github.com/goauthentik/authentik/commit/c10ae83ebf8c61de2f1922edf1fab504d9f3b06f](https://github.com/goauthentik/authentik/commit/c10ae83ebf8c61de2f1922edf1fab504d9f3b06f) (`x_refsource_MISC`)
- [https://github.com/goauthentik/authentik/commit/ec41732339726fba477182c0906a8d930b145beb](https://github.com/goauthentik/authentik/commit/ec41732339726fba477182c0906a8d930b145beb) (`x_refsource_MISC`)
- [https://docs.goauthentik.io/releases/2026.2#fixed-in-202627](https://docs.goauthentik.io/releases/2026.2#fixed-in-202627) (`x_refsource_MISC`)
- [https://docs.goauthentik.io/releases/2026.5#fixed-in-202657](https://docs.goauthentik.io/releases/2026.5#fixed-in-202657) (`x_refsource_MISC`)
- [https://docs.goauthentik.io/releases/2026.8#fixed-in-202682](https://docs.goauthentik.io/releases/2026.8#fixed-in-202682) (`x_refsource_MISC`)
- [https://github.com/goauthentik/authentik/releases/tag/version/2026.2.7](https://github.com/goauthentik/authentik/releases/tag/version/2026.2.7) (`x_refsource_MISC`)
- [https://github.com/goauthentik/authentik/releases/tag/version/2026.5.7](https://github.com/goauthentik/authentik/releases/tag/version/2026.5.7) (`x_refsource_MISC`)
- [https://github.com/goauthentik/authentik/releases/tag/version/2026.8.2](https://github.com/goauthentik/authentik/releases/tag/version/2026.8.2) (`x_refsource_MISC`)

### Affected packages

- `authentik` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+authentik+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @jvanbruegge, @rissson

## [CVE-2026-94613](https://nvd.nist.gov/vuln/detail/CVE-2026-94613)

**7.5 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**authentik: Denial of Service via Document Type Declarations in SAML Messages**
authentik is an open-source identity provider. Prior to 2026.2.7, 2026.5.7, and 2026.8.2, an unauthenticated attacker can submit a malformed SAML message to an authentik deployment using SAML in either the identity-provider or SAML source role. The message can stop the worker handling /application/saml/* or /source/saml/*, causing the requests assigned to that worker to fail. Worker process termination and automatic restart do not destroy database-backed sessions, but continued malicious messages can cause a sustained share of legitimate traffic to fail. Other protocol implementations are not affected. This issue is fixed in versions 2026.2.7, 2026.5.7, and 2026.8.2.

### References

- [https://github.com/goauthentik/authentik/security/advisories/GHSA-cxwx-9x59-28qm](https://github.com/goauthentik/authentik/security/advisories/GHSA-cxwx-9x59-28qm) (`x_refsource_CONFIRM`)
- [https://github.com/goauthentik/authentik/pull/25959](https://github.com/goauthentik/authentik/pull/25959) (`x_refsource_MISC`)
- [https://github.com/goauthentik/authentik/pull/25964](https://github.com/goauthentik/authentik/pull/25964) (`x_refsource_MISC`)
- [https://github.com/goauthentik/authentik/pull/25969](https://github.com/goauthentik/authentik/pull/25969) (`x_refsource_MISC`)
- [https://github.com/goauthentik/authentik/pull/25974](https://github.com/goauthentik/authentik/pull/25974) (`x_refsource_MISC`)
- [https://github.com/goauthentik/authentik/commit/03d19d63b8d8dd7bc3de7cf6e57c6df341a9fc86](https://github.com/goauthentik/authentik/commit/03d19d63b8d8dd7bc3de7cf6e57c6df341a9fc86) (`x_refsource_MISC`)
- [https://github.com/goauthentik/authentik/commit/4cf2f803b1c2ef38c224eead375fd057a10ee8ac](https://github.com/goauthentik/authentik/commit/4cf2f803b1c2ef38c224eead375fd057a10ee8ac) (`x_refsource_MISC`)
- [https://github.com/goauthentik/authentik/commit/732adad26bb97361b6bf25ef138df5c16471ba1f](https://github.com/goauthentik/authentik/commit/732adad26bb97361b6bf25ef138df5c16471ba1f) (`x_refsource_MISC`)
- [https://github.com/goauthentik/authentik/commit/a029f5372295bfeb1e334855f78601681cdc9a2d](https://github.com/goauthentik/authentik/commit/a029f5372295bfeb1e334855f78601681cdc9a2d) (`x_refsource_MISC`)
- [https://docs.goauthentik.io/releases/2026.2#fixed-in-202627](https://docs.goauthentik.io/releases/2026.2#fixed-in-202627) (`x_refsource_MISC`)
- [https://docs.goauthentik.io/releases/2026.5#fixed-in-202657](https://docs.goauthentik.io/releases/2026.5#fixed-in-202657) (`x_refsource_MISC`)
- [https://docs.goauthentik.io/releases/2026.8#fixed-in-202682](https://docs.goauthentik.io/releases/2026.8#fixed-in-202682) (`x_refsource_MISC`)
- [https://github.com/goauthentik/authentik/releases/tag/version/2026.2.7](https://github.com/goauthentik/authentik/releases/tag/version/2026.2.7) (`x_refsource_MISC`)
- [https://github.com/goauthentik/authentik/releases/tag/version/2026.5.7](https://github.com/goauthentik/authentik/releases/tag/version/2026.5.7) (`x_refsource_MISC`)
- [https://github.com/goauthentik/authentik/releases/tag/version/2026.8.2](https://github.com/goauthentik/authentik/releases/tag/version/2026.8.2) (`x_refsource_MISC`)

### Affected packages

- `authentik` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+authentik+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @jvanbruegge, @rissson

## [CVE-2026-94611](https://nvd.nist.gov/vuln/detail/CVE-2026-94611)

**8.1 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**authentik: Stored credentials are readable with view permission alone**
authentik is an open-source identity provider. Prior to 2026.2.7, 2026.5.7, and 2026.8.2, authentik API serializers return stored credentials when an account has view permission on an affected configuration, even when that account is not authorized to change the configuration or read its secrets. Affected configurations include one-time code delivery by mail or SMS, outbound provisioning targets, device trust integrations, identity sources, the Kubernetes outpost integration, applications using a client or shared secret, and applications using a proxy provider. Deployments are affected when view permission is granted to accounts that are not intended to read these credentials; deployments where every viewer is permitted to read them are not affected. This issue is fixed in versions 2026.2.7, 2026.5.7, and 2026.8.2.

### References

- [https://github.com/goauthentik/authentik/security/advisories/GHSA-m9h4-7j9c-55x9](https://github.com/goauthentik/authentik/security/advisories/GHSA-m9h4-7j9c-55x9) (`x_refsource_CONFIRM`)
- [https://github.com/goauthentik/authentik/pull/25955](https://github.com/goauthentik/authentik/pull/25955) (`x_refsource_MISC`)
- [https://github.com/goauthentik/authentik/pull/25960](https://github.com/goauthentik/authentik/pull/25960) (`x_refsource_MISC`)
- [https://github.com/goauthentik/authentik/pull/25965](https://github.com/goauthentik/authentik/pull/25965) (`x_refsource_MISC`)
- [https://github.com/goauthentik/authentik/pull/25970](https://github.com/goauthentik/authentik/pull/25970) (`x_refsource_MISC`)
- [https://github.com/goauthentik/authentik/commit/4b3fad38be44ef3eef1f0baf83e7b3061229eb99](https://github.com/goauthentik/authentik/commit/4b3fad38be44ef3eef1f0baf83e7b3061229eb99) (`x_refsource_MISC`)
- [https://github.com/goauthentik/authentik/commit/5109a4d4998d6a5ee399ca3e22ba546231c140c7](https://github.com/goauthentik/authentik/commit/5109a4d4998d6a5ee399ca3e22ba546231c140c7) (`x_refsource_MISC`)
- [https://github.com/goauthentik/authentik/commit/6bed64ef80a4dd21011cce64c41b1e7c5640ecb3](https://github.com/goauthentik/authentik/commit/6bed64ef80a4dd21011cce64c41b1e7c5640ecb3) (`x_refsource_MISC`)
- [https://github.com/goauthentik/authentik/commit/77d2e24442c3eb6e88010f40aa569a8bfb584f99](https://github.com/goauthentik/authentik/commit/77d2e24442c3eb6e88010f40aa569a8bfb584f99) (`x_refsource_MISC`)
- [https://docs.goauthentik.io/releases/2026.2#fixed-in-202627](https://docs.goauthentik.io/releases/2026.2#fixed-in-202627) (`x_refsource_MISC`)
- [https://docs.goauthentik.io/releases/2026.5#fixed-in-202657](https://docs.goauthentik.io/releases/2026.5#fixed-in-202657) (`x_refsource_MISC`)
- [https://docs.goauthentik.io/releases/2026.8#fixed-in-202682](https://docs.goauthentik.io/releases/2026.8#fixed-in-202682) (`x_refsource_MISC`)
- [https://github.com/goauthentik/authentik/releases/tag/version/2026.2.7](https://github.com/goauthentik/authentik/releases/tag/version/2026.2.7) (`x_refsource_MISC`)
- [https://github.com/goauthentik/authentik/releases/tag/version/2026.5.7](https://github.com/goauthentik/authentik/releases/tag/version/2026.5.7) (`x_refsource_MISC`)
- [https://github.com/goauthentik/authentik/releases/tag/version/2026.8.2](https://github.com/goauthentik/authentik/releases/tag/version/2026.8.2) (`x_refsource_MISC`)

### Affected packages

- `authentik` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+authentik+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @jvanbruegge, @rissson

## [CVE-2026-94612](https://nvd.nist.gov/vuln/detail/CVE-2026-94612)

**7.4 HIGH** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:H/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**authentik: Authentication bypass via assertion confusion in SAML sources**
authentik is an open-source identity provider. Prior to 2026.2.7, 2026.5.7, and 2026.8.2, an authentik SAML Source verifies an assertion's signature and validity period but does not ensure that the identity provider issued the assertion for that Source or in response to a login request from that Source. The SAML Source also does not record already accepted assertions, allowing replay. An unauthenticated actor who possesses such a valid assertion can use an assertion intended for another service provider or reuse an earlier assertion to authenticate as the user named by the assertion. Only SAML Sources are affected; SAML Providers and other Source types are not affected. This issue is fixed in versions 2026.2.7, 2026.5.7, and 2026.8.2.

### References

- [https://github.com/goauthentik/authentik/security/advisories/GHSA-cqj8-fxxf-9pg7](https://github.com/goauthentik/authentik/security/advisories/GHSA-cqj8-fxxf-9pg7) (`x_refsource_CONFIRM`)
- [https://github.com/goauthentik/authentik/pull/25957](https://github.com/goauthentik/authentik/pull/25957) (`x_refsource_MISC`)
- [https://github.com/goauthentik/authentik/pull/25962](https://github.com/goauthentik/authentik/pull/25962) (`x_refsource_MISC`)
- [https://github.com/goauthentik/authentik/pull/25967](https://github.com/goauthentik/authentik/pull/25967) (`x_refsource_MISC`)
- [https://github.com/goauthentik/authentik/pull/25972](https://github.com/goauthentik/authentik/pull/25972) (`x_refsource_MISC`)
- [https://github.com/goauthentik/authentik/commit/287ea13cdc23c378abc20a7b71c9c7919a19a89a](https://github.com/goauthentik/authentik/commit/287ea13cdc23c378abc20a7b71c9c7919a19a89a) (`x_refsource_MISC`)
- [https://github.com/goauthentik/authentik/commit/355d8cc3d755fbba05fc5fa90ffbcbe6469acddd](https://github.com/goauthentik/authentik/commit/355d8cc3d755fbba05fc5fa90ffbcbe6469acddd) (`x_refsource_MISC`)
- [https://github.com/goauthentik/authentik/commit/54fac864a0b3bc00551af1908f662b3bf5cc6135](https://github.com/goauthentik/authentik/commit/54fac864a0b3bc00551af1908f662b3bf5cc6135) (`x_refsource_MISC`)
- [https://github.com/goauthentik/authentik/commit/984b0162711f0d1988ed33544d0a671c93e4ec76](https://github.com/goauthentik/authentik/commit/984b0162711f0d1988ed33544d0a671c93e4ec76) (`x_refsource_MISC`)
- [https://docs.goauthentik.io/releases/2026.2#fixed-in-202627](https://docs.goauthentik.io/releases/2026.2#fixed-in-202627) (`x_refsource_MISC`)
- [https://docs.goauthentik.io/releases/2026.5#fixed-in-202657](https://docs.goauthentik.io/releases/2026.5#fixed-in-202657) (`x_refsource_MISC`)
- [https://docs.goauthentik.io/releases/2026.8#fixed-in-202682](https://docs.goauthentik.io/releases/2026.8#fixed-in-202682) (`x_refsource_MISC`)
- [https://github.com/goauthentik/authentik/releases/tag/version/2026.2.7](https://github.com/goauthentik/authentik/releases/tag/version/2026.2.7) (`x_refsource_MISC`)
- [https://github.com/goauthentik/authentik/releases/tag/version/2026.5.7](https://github.com/goauthentik/authentik/releases/tag/version/2026.5.7) (`x_refsource_MISC`)
- [https://github.com/goauthentik/authentik/releases/tag/version/2026.8.2](https://github.com/goauthentik/authentik/releases/tag/version/2026.8.2) (`x_refsource_MISC`)

### Affected packages

- `authentik` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+authentik+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @jvanbruegge, @rissson

## [CVE-2026-94609](https://nvd.nist.gov/vuln/detail/CVE-2026-94609)

**8.8 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**authentik: Privilege Escalation to Superuser via Group Hierarchy**
authentik is an open-source identity provider. Prior to 2026.2.7, 2026.5.7, and 2026.8.2, an account with delegated permission to manage a group, group membership, or a user can grant superuser status to an account or assign an existing role to a group without holding the permissions that gate those privileges. Group hierarchy checks do not consistently account for superuser status inherited from ancestor groups, and role assignment to a group lacks the required authorization check. Only deployments that delegate these management capabilities to accounts that are not full administrators are affected. This issue is fixed in versions 2026.2.7, 2026.5.7, and 2026.8.2.

### References

- [https://github.com/goauthentik/authentik/security/advisories/GHSA-h6c5-mpvq-j4jc](https://github.com/goauthentik/authentik/security/advisories/GHSA-h6c5-mpvq-j4jc) (`x_refsource_CONFIRM`)
- [https://github.com/goauthentik/authentik/pull/25956](https://github.com/goauthentik/authentik/pull/25956) (`x_refsource_MISC`)
- [https://github.com/goauthentik/authentik/pull/25961](https://github.com/goauthentik/authentik/pull/25961) (`x_refsource_MISC`)
- [https://github.com/goauthentik/authentik/pull/25966](https://github.com/goauthentik/authentik/pull/25966) (`x_refsource_MISC`)
- [https://github.com/goauthentik/authentik/pull/25971](https://github.com/goauthentik/authentik/pull/25971) (`x_refsource_MISC`)
- [https://github.com/goauthentik/authentik/commit/5f95b86f6f70c3bd8c625a4f9ae474e235f84030](https://github.com/goauthentik/authentik/commit/5f95b86f6f70c3bd8c625a4f9ae474e235f84030) (`x_refsource_MISC`)
- [https://github.com/goauthentik/authentik/commit/67317f66f1b7eb16f2a26bf550dfd73699d49d87](https://github.com/goauthentik/authentik/commit/67317f66f1b7eb16f2a26bf550dfd73699d49d87) (`x_refsource_MISC`)
- [https://github.com/goauthentik/authentik/commit/67e470dde8c81a40ee27ec6e178462368c561a60](https://github.com/goauthentik/authentik/commit/67e470dde8c81a40ee27ec6e178462368c561a60) (`x_refsource_MISC`)
- [https://github.com/goauthentik/authentik/commit/898e4e4fa070642a3541a376af0de64fe3ffeb67](https://github.com/goauthentik/authentik/commit/898e4e4fa070642a3541a376af0de64fe3ffeb67) (`x_refsource_MISC`)
- [https://docs.goauthentik.io/releases/2026.2#fixed-in-202627](https://docs.goauthentik.io/releases/2026.2#fixed-in-202627) (`x_refsource_MISC`)
- [https://docs.goauthentik.io/releases/2026.5#fixed-in-202657](https://docs.goauthentik.io/releases/2026.5#fixed-in-202657) (`x_refsource_MISC`)
- [https://docs.goauthentik.io/releases/2026.8#fixed-in-202682](https://docs.goauthentik.io/releases/2026.8#fixed-in-202682) (`x_refsource_MISC`)
- [https://github.com/goauthentik/authentik/releases/tag/version/2026.2.7](https://github.com/goauthentik/authentik/releases/tag/version/2026.2.7) (`x_refsource_MISC`)
- [https://github.com/goauthentik/authentik/releases/tag/version/2026.5.7](https://github.com/goauthentik/authentik/releases/tag/version/2026.5.7) (`x_refsource_MISC`)
- [https://github.com/goauthentik/authentik/releases/tag/version/2026.8.2](https://github.com/goauthentik/authentik/releases/tag/version/2026.8.2) (`x_refsource_MISC`)

### Affected packages

- `authentik` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+authentik+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @jvanbruegge, @rissson

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/566780
