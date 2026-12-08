From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rabbitmq-server: security issues < 4.3.8
Date: Tue, 08 Dec 2026 13:59:10 +0000
Message-ID: <599270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599270
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3795)

## [CVE-2026-144250](https://tracker.security.nixos.org/suggestions/by-id/84063) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144250))

**2.3 LOW** | CVSS:4.0/AV:N/AC:L/AT:P/PR:L/UI:N/VC:L/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): Low (L)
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
- Modified Privileges Required (MPR): Low (L)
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

**RabbitMQ Server 4.3.0 before 4.3.6 Vhost Existence Disclosure via Stream Consumers Endpoint**
RabbitMQ Server 3.13.x before 3.13.20, 4.0.x before 4.0.25, 4.1.x before 4.1.16, 4.2.x before 4.2.11, and 4.3.x before 4.3.6 contains an information disclosure vulnerability in the Stream management plugin, whose consumers endpoint checks vhost existence before enforcing vhost-level authorization. Authenticated management users without permissions on a vhost can request GET /api/stream/consumers/:vhost and compare 200 versus 404 responses to enumerate other tenants' vhost names.

### References

- [GitHub Security Advisory (GHSA-342v-cj47-c9g8)](https://github.com/rabbitmq/rabbitmq-server/security/advisories/GHSA-342v-cj47-c9g8) (`exploit`, `vendor-advisory`)
- [VulnCheck Advisory: RabbitMQ Server 4.3.0 before 4.3.6 Vhost Existence Disclosure via Stream Consumers Endpoint](https://www.vulncheck.com/advisories/rabbitmq-server-4.3.0-before-4.3.6-vhost-existence-disclosure-via-stream-consumers-endpoint) (`third-party-advisory`)

## [CVE-2026-144237](https://tracker.security.nixos.org/suggestions/by-id/84355) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144237))

**5.1 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:P/PR:L/UI:N/VC:N/VI:N/VA:N/SC:L/SI:H/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): Low (L)
- Subsequent System Impact Integrity (SI): High (H)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): None (N)
- Modified Subsequent System Impact Confidentiality (MSC): Low (L)
- Modified Subsequent System Impact Integrity (MSI): High (H)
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

**RabbitMQ Server 4.4.0 LDAP Backend Authorization Bypass via Unescaped Regex Variables**
RabbitMQ Server 4.4.0 before 4.4.1, 4.3.0 before 4.3.8, 4.2.0 before 4.2.13, 4.1.0 before 4.1.18, and 3.13.0 before 3.13.22 contains an authorization bypass in the LDAP backend because ${username} and other variables are substituted unescaped into match-form access query regular expressions. An authenticated principal whose name contains PCRE metacharacters can rewrite the pattern to gain configure, write, and read access to other principals' queues and exchanges in the same vhost.

### References

- [GitHub Security Advisory (GHSA-hqjp-fc45-wj4f)](https://github.com/rabbitmq/rabbitmq-server/security/advisories/GHSA-hqjp-fc45-wj4f) (`vendor-advisory`)
- [VulnCheck Advisory: RabbitMQ Server 4.4.0 LDAP Backend Authorization Bypass via Unescaped Regex Variables](https://www.vulncheck.com/advisories/rabbitmq-server-4.4.0-ldap-backend-authorization-bypass-via-unescaped-regex-variables) (`third-party-advisory`)

## [CVE-2026-144240](https://tracker.security.nixos.org/suggestions/by-id/84430) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144240))

**5.7 MEDIUM** | CVSS:4.0/AV:L/AC:L/AT:P/PR:L/UI:N/VC:H/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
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

**RabbitMQ amqp10_client 4.3.0 before 4.3.7 SASL Credential Exposure in Crash Dumps**
The amqp10_client Erlang AMQP 1.0 client library 3.13.0 before 3.13.21, 4.1.0 before 4.1.17, 4.2.0 before 4.2.12, and 4.3.0 before 4.3.7 fails to redact SASL credentials because amqp10_client_connection:format_status/1 only matches {plain, User, Pwd}, not the stored {plaintext, Bin} or {encrypted, Bin} shape. Attackers with access to crash dumps or sys:get_status output can recover broker passwords when no obfuscation secret is configured, which is the library default.

### References

- [GitHub Security Advisory (GHSA-mhh3-4wv2-rrj7)](https://github.com/rabbitmq/rabbitmq-server/security/advisories/GHSA-mhh3-4wv2-rrj7) (`exploit`, `vendor-advisory`)
- [VulnCheck Advisory: RabbitMQ amqp10_client 4.3.0 before 4.3.7 SASL Credential Exposure in Crash Dumps](https://www.vulncheck.com/advisories/rabbitmq-amqp10-client-4.3.0-before-4.3.7-sasl-credential-exposure-in-crash-dumps) (`third-party-advisory`)

## [CVE-2026-144236](https://tracker.security.nixos.org/suggestions/by-id/84566) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144236))

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:N/VI:N/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): Low (L)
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

**RabbitMQ Server 4.4.0 before 4.4.1 AMQP 1.0 Denial of Service via Modified Outcome**
RabbitMQ Server 3.13.0 before 3.13.22, 4.1.0 before 4.1.18, 4.2.0 before 4.2.13, 4.3.0 before 4.3.8, and 4.4.0 before 4.4.1 strips AMQP types from x- annotations in the AMQP 1.0 modified outcome, and mc_util:infer_type/1 crashes restoring float, double, or null values on quorum queue messages. An authenticated consumer can settle a message this way to repeatedly close other AMQP 1.0 consumers' sessions, lose messages dead-lettered at-most-once into a stream, or halt at-least-once dead-lettering for all virtual hosts on the node.

### References

- [GitHub Security Advisory (GHSA-4965-vg44-xv63)](https://github.com/rabbitmq/rabbitmq-server/security/advisories/GHSA-4965-vg44-xv63) (`vendor-advisory`)
- [VulnCheck Advisory: RabbitMQ Server 4.4.0 before 4.4.1 AMQP 1.0 Denial of Service via Modified Outcome](https://www.vulncheck.com/advisories/rabbitmq-server-4.4.0-before-4.4.1-amqp-1.0-denial-of-service-via-modified-outcome) (`third-party-advisory`)

## [CVE-2026-144234](https://tracker.security.nixos.org/suggestions/by-id/84549) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144234))

**7.6 HIGH** | CVSS:4.0/AV:N/AC:L/AT:P/PR:N/UI:P/VC:H/VI:H/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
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
- Modified Privileges Required (MPR): None (N)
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

**RabbitMQ Server 4.4.0 CSRF in Management API via text/plain Requests**
RabbitMQ Server 3.13.0 before 3.13.22, 4.1.0 before 4.1.18, 4.2.0 before 4.2.13, 4.3.0 before 4.3.8, and 4.4.0 before 4.4.1 contains a cross-site request forgery vulnerability in the Management API, which relies solely on HTTP Basic authentication without anti-CSRF tokens and accepts state-changing requests with a text/plain or missing Content-Type. Attackers can host cross-site HTML forms or no-cors fetch requests that avoid CORS preflight and reuse a victim's cached Basic credentials to publish or consume messages.

### References

- [GitHub Security Advisory (GHSA-c22p-g5xq-x5jm)](https://github.com/rabbitmq/rabbitmq-server/security/advisories/GHSA-c22p-g5xq-x5jm) (`exploit`, `vendor-advisory`)
- [VulnCheck Advisory: RabbitMQ Server 4.4.0 CSRF in Management API via text/plain Requests](https://www.vulncheck.com/advisories/rabbitmq-server-4.4.0-csrf-in-management-api-via-text-plain-requests) (`third-party-advisory`)

## [CVE-2026-144247](https://tracker.security.nixos.org/suggestions/by-id/84562) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144247))

**8.2 HIGH** | CVSS:4.0/AV:N/AC:L/AT:P/PR:N/UI:N/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): High (H)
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

**RabbitMQ Server 4.3.0 before 4.3.7 LDAP Log Amplification via Format String**
RabbitMQ Server 3.13.0 before 3.13.21, 4.1.0 before 4.1.17, 4.2.0 before 4.2.12, and 4.3.0 before 4.3.7 contains a format string vulnerability in rabbitmq_auth_backend_ldap, which returns the rejected user_dn_pattern bind DN as an Erlang format string. Unauthenticated attackers can send failed AMQP PLAIN logins with usernames such as ~10000n to amplify log, disk, and per-connection memory consumption.

### References

- [GitHub Security Advisory (GHSA-3wxh-g236-vm46)](https://github.com/rabbitmq/rabbitmq-server/security/advisories/GHSA-3wxh-g236-vm46) (`vendor-advisory`)
- [VulnCheck Advisory: RabbitMQ Server 4.3.0 before 4.3.7 LDAP Log Amplification via Format String](https://www.vulncheck.com/advisories/rabbitmq-server-4.3.0-before-4.3.7-ldap-log-amplification-via-format-string) (`third-party-advisory`)

## [CVE-2026-144251](https://tracker.security.nixos.org/suggestions/by-id/84756) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144251))

**6.0 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:P/PR:L/UI:N/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): High (H)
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

**RabbitMQ Server 4.3.0 before 4.3.6 MQTT Retained Message Store Memory Exhaustion**
RabbitMQ Server 3.13.0 before 3.13.20, 4.0.0 before 4.0.25, 4.1.0 before 4.1.16, 4.2.0 before 4.2.11, and 4.3.0 before 4.3.6 has an MQTT plugin retained message store with no size or count limit that is held in memory, survives restarts, and is never reclaimed. An authenticated MQTT client with write permission can retain-publish large payloads to many distinct topics, permanently latching the node's memory alarm so that no MQTT client can connect.

### References

- [GitHub Security Advisory (GHSA-5jgm-jxp7-gwjh)](https://github.com/rabbitmq/rabbitmq-server/security/advisories/GHSA-5jgm-jxp7-gwjh) (`vendor-advisory`)
- [VulnCheck Advisory: RabbitMQ Server 4.3.0 before 4.3.6 MQTT Retained Message Store Memory Exhaustion](https://www.vulncheck.com/advisories/rabbitmq-server-4.3.0-before-4.3.6-mqtt-retained-message-store-memory-exhaustion) (`third-party-advisory`)

## [CVE-2026-144253](https://tracker.security.nixos.org/suggestions/by-id/84799) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144253))

**7.7 HIGH** | CVSS:4.0/AV:N/AC:H/AT:P/PR:L/UI:N/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
- Modified Vulnerable System Impact Availability (MVA): High (H)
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

**RabbitMQ before 3.13.19 Policymaker RCE via federation-management nonmember RPC**
RabbitMQ 3.13.x before 3.13.19, 4.0.x before 4.0.24, 4.1.x before 4.1.15, 4.2.x before 4.2.10, and 4.3.x before 4.3.5 allows a policymaker-tagged management user to execute arbitrary BEAM functions because the federation-management link restart route calls rpc:call/5 on a user-supplied node without validating cluster membership. Attackers can create attacker node atoms via global-parameter names, trigger two concurrent outbound distribution handshakes, and reflect the OTP 27 cookie digest between them to authenticate and invoke rex with controlled module, function, and arguments.

### References

- [GitHub Security Advisory (GHSA-27gv-h5q6-cpwg)](https://github.com/rabbitmq/rabbitmq-server/security/advisories/GHSA-27gv-h5q6-cpwg) (`vendor-advisory`)
- [Patch Commit](https://github.com/rabbitmq/rabbitmq-server/commit/84fc5f46119a1fbe876fcd7919dc036663f45671) (`patch`)
- [VulnCheck Advisory: RabbitMQ before 3.13.19 Policymaker RCE via federation-management nonmember RPC](https://www.vulncheck.com/advisories/rabbitmq-before-3.13.19-policymaker-rce-via-federation-management-nonmember-rpc) (`third-party-advisory`)

## [CVE-2026-144235](https://tracker.security.nixos.org/suggestions/by-id/84810) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144235))

**2.3 LOW** | CVSS:4.0/AV:N/AC:L/AT:P/PR:L/UI:N/VC:N/VI:L/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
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

**RabbitMQ Server from 4.4.0 before 4.4.1 Topic Authorization Bypass via Dead Letter Exchange**
RabbitMQ Server 3.13.0 before 3.13.22, 4.1.0 before 4.1.18, 4.2.0 before 4.2.13, 4.3.0 before 4.3.8, and 4.4.0 before 4.4.1 does not check x-dead-letter-routing-key against topic permissions when a queue is declared, and dead-lettered messages are routed with broker authority. Authenticated users can declare a queue with x-dead-letter-exchange, a forbidden x-dead-letter-routing-key, and x-message-ttl=0 to publish messages on topic routing keys outside their write pattern.

### References

- [GitHub Security Advisory (GHSA-8c56-38wg-g99q)](https://github.com/rabbitmq/rabbitmq-server/security/advisories/GHSA-8c56-38wg-g99q) (`vendor-advisory`)
- [VulnCheck Advisory: RabbitMQ Server from 4.4.0 before 4.4.1 Topic Authorization Bypass via Dead Letter Exchange](https://www.vulncheck.com/advisories/rabbitmq-server-from-4.4.0-before-4.4.1-topic-authorization-bypass-via-dead-letter-exchange) (`third-party-advisory`)

## [CVE-2026-144263](https://tracker.security.nixos.org/suggestions/by-id/84814) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144263))

**6.0 MEDIUM** | CVSS:4.0/AV:N/AC:H/AT:P/PR:L/UI:N/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): High (H)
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

**RabbitMQ before 4.2.10 Quadratic Memory DoS via direct reply-to**
RabbitMQ 4.2.x before 4.2.10 and 4.3.x before 4.3.5 decodes the channel PID from direct reply-to addresses but discards the capability-key suffix without validating it, so distinct forged reply-to names resolve to the same channel. An authenticated AMQP user can place many forged names in one message's CC header, causing quadratic mailbox memory growth that exhausts broker node memory.

### References

- [GitHub Security Advisory (GHSA-6chv-gv3h-cvcj)](https://github.com/rabbitmq/rabbitmq-server/security/advisories/GHSA-6chv-gv3h-cvcj) (`vendor-advisory`)
- [VulnCheck Advisory: RabbitMQ before 4.2.10 Quadratic Memory DoS via direct reply-to](https://www.vulncheck.com/advisories/rabbitmq-before-4.2.10-quadratic-memory-dos-via-direct-reply-to) (`third-party-advisory`)

## [CVE-2026-144255](https://tracker.security.nixos.org/suggestions/by-id/85149) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144255))

**2.3 LOW** | CVSS:4.0/AV:N/AC:L/AT:P/PR:L/UI:N/VC:N/VI:N/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): Low (L)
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

**RabbitMQ before 4.2.10 Denial of Service via consistent-hash exchange DLX**
RabbitMQ 3.13.x before 3.13.20, 4.0.x before 4.0.25, 4.1.x before 4.1.16, 4.2.x before 4.2.10, and 4.3.x before 4.3.5 crash in the x-consistent-hash exchange when the exchange has two or more buckets and the hash-header value is an empty AMQP field array. An authenticated attacker with write access can publish a persistent message with an empty array header that dead-letters through the exchange, repeatedly crashing the victim classic queue process until its supervisor exhausts restart attempts.

### References

- [GitHub Security Advisory (GHSA-pj8f-mw2q-3xjj)](https://github.com/rabbitmq/rabbitmq-server/security/advisories/GHSA-pj8f-mw2q-3xjj) (`exploit`, `vendor-advisory`)
- [VulnCheck Advisory: RabbitMQ before 4.2.10 Denial of Service via consistent-hash exchange DLX](https://www.vulncheck.com/advisories/rabbitmq-before-4.2.10-denial-of-service-via-consistent-hash-exchange-dlx) (`third-party-advisory`)

## [CVE-2026-144248](https://tracker.security.nixos.org/suggestions/by-id/84058) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144248))

**4.9 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:P/PR:L/UI:N/VC:N/VI:N/VA:N/SC:H/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): High (H)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): None (N)
- Modified Subsequent System Impact Confidentiality (MSC): High (H)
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

**RabbitMQ Server 4.3.0 before 4.3.6 STOMP Insufficient Session Expiration**
RabbitMQ Server 3.13.x before 3.13.20, 4.0.x before 4.0.25, 4.1.x before 4.1.16, 4.2.x before 4.2.11, and 4.3.x before 4.3.6 contains an insufficient session expiration vulnerability in the STOMP adapter, which does not terminate an authenticated consumer when the OAuth JWT used for CONNECT expires. Clients that subscribe while the token is valid continue receiving MESSAGE frames after expiry, exposing queue message payloads beyond the intended credential lifetime.

### References

- [GitHub Security Advisory (GHSA-j6hc-926v-qwq2)](https://github.com/rabbitmq/rabbitmq-server/security/advisories/GHSA-j6hc-926v-qwq2) (`exploit`, `vendor-advisory`)
- [VulnCheck Advisory: RabbitMQ Server 4.3.0 before 4.3.6 STOMP Insufficient Session Expiration](https://www.vulncheck.com/advisories/rabbitmq-server-4.3.0-before-4.3.6-stomp-insufficient-session-expiration) (`third-party-advisory`)

## [CVE-2026-144233](https://tracker.security.nixos.org/suggestions/by-id/84119) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144233))

**9.1 CRITICAL** | CVSS:4.0/AV:N/AC:L/AT:P/PR:N/UI:N/VC:H/VI:H/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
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

**RabbitMQ 4.4.0 Authentication Bypass via OAuth2 Token-Endpoint Proxy**
RabbitMQ rabbitmq-server 4.2.9 before 4.2.13, 4.3.3 before 4.3.8, and 4.4.0 before 4.4.1 lacks caller authentication on the management plugin's /js/oidc-oauth/token-endpoint proxy, which relays requests to the OAuth2 provider with the broker's client secret. Unauthenticated attackers can POST client_credentials or password grants with chosen scopes to mint JWTs accepted by the management API and AMQP 0-9-1 listener.

### References

- [GitHub Security Advisory (GHSA-cfvg-5q96-8mhm)](https://github.com/rabbitmq/rabbitmq-server/security/advisories/GHSA-cfvg-5q96-8mhm) (`exploit`, `vendor-advisory`)
- https://github.com/rabbitmq/rabbitmq-server/commit/cf3a94c761a36b7cb6cab6904d4723b7571d6bf0 (`patch`)
- [VulnCheck Advisory: RabbitMQ 4.4.0 Authentication Bypass via OAuth2 Token-Endpoint Proxy](https://www.vulncheck.com/advisories/rabbitmq-4.4.0-authentication-bypass-via-oauth2-token-endpoint-proxy) (`third-party-advisory`)

## [CVE-2026-145663](https://tracker.security.nixos.org/suggestions/by-id/87246) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-145663))

**6.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:P/PR:N/UI:N/VC:N/VI:N/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): Low (L)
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

**RabbitMQ Server 3.13.0 before 3.13.19 STOMP Pre-Authentication Frame Size Limit Bypass**
RabbitMQ Server 3.13.0 before 3.13.19, 4.0.0 before 4.0.24, 4.1.0 before 4.1.15, 4.2.0 before 4.2.10, and 4.3.0 before 4.3.5 does not enforce the 64KB unauthenticated STOMP frame size limit, because rabbit_stomp_reader applies the 4MB limit to all connections. Unauthenticated remote attackers can open many STOMP connections sending 4MB frames to exhaust server memory.

### References

- [GitHub Security Advisory (GHSA-6xpg-rfmh-grhq)](https://github.com/rabbitmq/rabbitmq-server/security/advisories/GHSA-6xpg-rfmh-grhq) (`vendor-advisory`)
- [VulnCheck Advisory: RabbitMQ Server 3.13.0 before 3.13.19 STOMP Pre-Authentication Frame Size Limit Bypass](https://www.vulncheck.com/advisories/rabbitmq-server-3.13.0-before-3.13.19-stomp-pre-authentication-frame-size-limit-bypass) (`third-party-advisory`)

## [CVE-2026-144252](https://tracker.security.nixos.org/suggestions/by-id/84148) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144252))

**6.0 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:P/PR:L/UI:N/VC:H/VI:N/VA:N/SC:L/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): Low (L)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): None (N)
- Modified Subsequent System Impact Confidentiality (MSC): Low (L)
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

**RabbitMQ Server 3.13.0 before 3.13.19 Shovel Credential Disclosure via Management API**
RabbitMQ rabbitmq-server 3.13.0 before 3.13.19, 4.0.0 before 4.0.24, 4.1.0 before 4.1.15, 4.2.0 before 4.2.10, and 4.3.0 before 4.3.5 returns unredacted dynamic shovel definitions from the per-shovel management HTTP API while authorizing reads with only the monitoring tag. An authenticated monitoring user with vhost access can request GET /api/shovels/vhost/{vhost}/{name} to obtain cleartext src-uri and dest-uri credentials for the shovel's source and destination brokers.

### References

- [GitHub Security Advisory (GHSA-6gmw-wxch-cvvc)](https://github.com/rabbitmq/rabbitmq-server/security/advisories/GHSA-6gmw-wxch-cvvc) (`exploit`, `vendor-advisory`)
- [VulnCheck Advisory: RabbitMQ Server 3.13.0 before 3.13.19 Shovel Credential Disclosure via Management API](https://www.vulncheck.com/advisories/rabbitmq-server-3.13.0-before-3.13.19-shovel-credential-disclosure-via-management-api) (`third-party-advisory`)

## [CVE-2026-144254](https://tracker.security.nixos.org/suggestions/by-id/83988) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144254))

**7.5 HIGH** | CVSS:4.0/AV:N/AC:H/AT:P/PR:H/UI:N/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): High (H)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): High (H)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
- Modified Vulnerable System Impact Availability (MVA): High (H)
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

**RabbitMQ 3.13.0 before 3.13.19 Authenticated Administrator RCE via Erlang Distribution Reflection**
RabbitMQ 3.13.0 before 3.13.19, 4.0.0 before 4.0.24, 4.1.0 before 4.1.15, 4.2.0 before 4.2.10, and 4.3.0 before 4.3.5 allow a management user with the administrator tag to execute arbitrary BEAM functions without the Erlang cookie, because global-parameter names become node atoms, DELETE /api/reset/:node contacts nodes before checking cluster membership, and OTP 27's legacy cookie digest is not bound to peer identity. An attacker interns attacker-controlled node names via /api/global-parameters, sends concurrent reset requests to open two outbound distribution handshakes, reflects the cookie digest between them, and invokes arbitrary functions through rex.

### References

- [GitHub Security Advisory (GHSA-3526-xvv4-q9mr)](https://github.com/rabbitmq/rabbitmq-server/security/advisories/GHSA-3526-xvv4-q9mr) (`exploit`, `vendor-advisory`)
- [VulnCheck Advisory: RabbitMQ 3.13.0 before 3.13.19 Authenticated Administrator RCE via Erlang Distribution Reflection](https://www.vulncheck.com/advisories/rabbitmq-3.13.0-before-3.13.19-authenticated-administrator-rce-via-erlang-distribution-reflection) (`third-party-advisory`)

## [CVE-2026-144249](https://tracker.security.nixos.org/suggestions/by-id/84314) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144249))

**2.3 LOW** | CVSS:4.0/AV:N/AC:L/AT:P/PR:L/UI:N/VC:L/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): Low (L)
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
- Modified Privileges Required (MPR): Low (L)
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

**RabbitMQ Server 4.3.0 before 4.3.6 Vhost and Stream Enumeration via Stream Publisher API**
RabbitMQ Server 4.3.0 before 4.3.6, 4.2.0 before 4.2.11, 4.1.0 before 4.1.16, 4.0.0 before 4.0.25, and 3.13.0 before 3.13.20 contains an information disclosure vulnerability in rabbit_stream_publishers_mgmt, which checks whether the requested vhost and stream exist before verifying the caller's vhost permissions. Authenticated management-tagged users without permissions on a vhost can request /api/stream/publishers/:vhost and /api/stream/publishers/:vhost/:queue and distinguish 200 from 404 responses to enumerate vhost and Stream queue names.

### References

- [GitHub Security Advisory (GHSA-6jvc-jx8w-m757)](https://github.com/rabbitmq/rabbitmq-server/security/advisories/GHSA-6jvc-jx8w-m757) (`vendor-advisory`)
- [VulnCheck Advisory: RabbitMQ Server 4.3.0 before 4.3.6 Vhost and Stream Enumeration via Stream Publisher API](https://www.vulncheck.com/advisories/rabbitmq-server-4.3.0-before-4.3.6-vhost-and-stream-enumeration-via-stream-publisher-api) (`third-party-advisory`)
- [Patch Commit](https://github.com/rabbitmq/rabbitmq-server/blob/a509158b1b1e21c892a7f1dacbe0d158076dc7b8/deps/rabbitmq_stream_management/src/rabbit_stream_publishers_mgmt.erl#L39-L58) (`technical-description`)

## [CVE-2026-144241](https://tracker.security.nixos.org/suggestions/by-id/84361) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144241))

**5.7 MEDIUM** | CVSS:4.0/AV:N/AC:H/AT:P/PR:L/UI:A/VC:H/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Active (A)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Active (A)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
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

**RabbitMQ Server 3.13.19 before 3.13.21 HTML Injection via OAuth Login Warning**
RabbitMQ Server 3.13.19 before 3.13.21, 4.1.15 before 4.1.17, 4.2.10 before 4.2.12, and 4.3.5 before 4.3.7 contains an HTML injection vulnerability in the rabbitmq_management plugin's OAuth login warning, because check_bad_response passes the server-supplied 401/403 error reason to the login_oauth.ejs template unescaped. An attacker with configure permission can declare a queue whose name contains an HTML <base> payload; when a victim lacking read permission on it requests messages, the injected element retargets the UI's periodic refresh requests to an attacker origin, leaking the victim's Authorization header.

### References

- [GitHub Security Advisory (GHSA-6wvj-vwrc-wcrm)](https://github.com/rabbitmq/rabbitmq-server/security/advisories/GHSA-6wvj-vwrc-wcrm) (`vendor-advisory`)
- [VulnCheck Advisory: RabbitMQ Server 3.13.19 before 3.13.21 HTML Injection via OAuth Login Warning](https://www.vulncheck.com/advisories/rabbitmq-server-3.13.19-before-3.13.21-html-injection-via-oauth-login-warning) (`third-party-advisory`)

## [CVE-2026-144239](https://tracker.security.nixos.org/suggestions/by-id/84773) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144239))

**7.1 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): High (H)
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

**RabbitMQ Server 4.3.0 before 4.3.7 Memory DoS via Incomplete AMQP 0-9-1 Messages**
RabbitMQ Server 3.13.0 before 3.13.21, 4.1.0 before 4.1.17, 4.2.0 before 4.2.12, and 4.3.0 before 4.3.7 allows memory exhaustion because max_message_size is enforced only after the final AMQP 0-9-1 body frame arrives, so body fragments of incomplete messages are buffered without limit. An authenticated user can declare body sizes up to 512 MiB on many channels and withhold the last frame, causing an OOM kill or node-wide publisher blocking.

### References

- [GitHub Security Advisory (GHSA-9h6g-46wc-m2f5)](https://github.com/rabbitmq/rabbitmq-server/security/advisories/GHSA-9h6g-46wc-m2f5) (`vendor-advisory`)
- [VulnCheck Advisory: RabbitMQ Server 4.3.0 before 4.3.7 Memory DoS via Incomplete AMQP 0-9-1 Messages](https://www.vulncheck.com/advisories/rabbitmq-server-4.3.0-before-4.3.7-memory-dos-via-incomplete-amqp-0-9-1-messages) (`third-party-advisory`)

## [CVE-2026-144246](https://tracker.security.nixos.org/suggestions/by-id/84015) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144246))

**6.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:N/VI:N/VA:N/SC:N/SI:N/SA:H
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): None (N)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
- Modified Subsequent System Impact Integrity (MSI): Negligible (N)
- Modified Subsequent System Impact Availability (MSA): High (H)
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

**RabbitMQ from 4.3.0 before 4.3.7 Denial of Service via AMQP Message Conversion**
RabbitMQ 4.1.0 before 4.1.17, 4.2.0 before 4.2.12, and 4.3.0 before 4.3.7 does not enforce the 255-byte shortstr key limit when converting nested maps in AMQP 1.0 application properties to AMQP 0.9.1 field tables, causing a content_properties_shortstr_overflow that tears down consumer connections. A user with only write permission on a shared exchange can publish such a message, repeatedly disconnecting AMQP 0.9.1 consumers of bound queues and causing unbounded broker log growth.

### References

- [GitHub Security Advisory (GHSA-g73v-gcjq-2g4h)](https://github.com/rabbitmq/rabbitmq-server/security/advisories/GHSA-g73v-gcjq-2g4h) (`exploit`, `vendor-advisory`)
- [VulnCheck Advisory: RabbitMQ from 4.3.0 before 4.3.7 Denial of Service via AMQP Message Conversion](https://www.vulncheck.com/advisories/rabbitmq-from-4.3.0-before-4.3.7-denial-of-service-via-amqp-message-conversion) (`third-party-advisory`)

## [CVE-2026-144238](https://tracker.security.nixos.org/suggestions/by-id/84820) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144238))

**2.3 LOW** | CVSS:4.0/AV:N/AC:L/AT:P/PR:L/UI:N/VC:L/VI:L/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
- Modified Vulnerable System Impact Availability (MVA): Low (L)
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

**RabbitMQ 4.4.0 Auth Cache Accepts Expired OAuth2 JWTs for Management Requests**
RabbitMQ rabbitmq-server 4.2.0 before 4.2.13, 4.3.0 before 4.3.8, and 4.4.0 before 4.4.1 contains an insufficient session expiration flaw: when rabbitmq_auth_backend_cache wraps rabbit_auth_backend_oauth2, a previously accepted JWT stays valid past its exp time until the cache TTL elapses. A holder of the expired token can issue new management HTTP requests in that window using its former permissions, such as reading queue messages or creating administrator users.

### References

- [GitHub Security Advisory (GHSA-6q46-pxw7-rfv2)](https://github.com/rabbitmq/rabbitmq-server/security/advisories/GHSA-6q46-pxw7-rfv2) (`exploit`, `vendor-advisory`)
- [VulnCheck Advisory: RabbitMQ 4.4.0 Auth Cache Accepts Expired OAuth2 JWTs for Management Requests](https://www.vulncheck.com/advisories/rabbitmq-4.4.0-auth-cache-accepts-expired-oauth2-jwts-for-management-requests) (`third-party-advisory`)

## [CVE-2026-144242](https://tracker.security.nixos.org/suggestions/by-id/84840) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144242))

**2.3 LOW** | CVSS:4.0/AV:N/AC:L/AT:P/PR:L/UI:N/VC:N/VI:L/VA:N/SC:N/SI:L/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): Low (L)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
- Modified Vulnerable System Impact Availability (MVA): None (N)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
- Modified Subsequent System Impact Integrity (MSI): Low (L)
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

**RabbitMQ Server 4.3.0 before 4.3.7 Predictable Direct Reply-To Key Injection**
RabbitMQ Server 4.2.x before 4.2.12 and 4.3.x before 4.3.7 generates direct reply-to keys with the non-cryptographic rabbit_guid:gen/0 function, whose reversible per-process chain lets later keys from the same channel or session be derived. An authenticated peer that receives a victim's reply-to addresses can compute keys used with other peers and inject forged RPC replies into those conversations.

### References

- [GitHub Security Advisory (GHSA-w4p7-ffvp-qv8g)](https://github.com/rabbitmq/rabbitmq-server/security/advisories/GHSA-w4p7-ffvp-qv8g) (`vendor-advisory`)
- [VulnCheck Advisory: RabbitMQ Server 4.3.0 before 4.3.7 Predictable Direct Reply-To Key Injection](https://www.vulncheck.com/advisories/rabbitmq-server-4.3.0-before-4.3.7-predictable-direct-reply-to-key-injection) (`third-party-advisory`)

## Affected packages

- `rabbitmq-server` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rabbitmq-server+in%3Atitle))
  - 4.3.1@master
  - 4.2.9@release-26.05
  - 4.3.1@release-26.11

## Affected package maintainers

@samueltardieu

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599270
