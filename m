From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: phpExtensions.swoole: security issues < 6.2.7, < 6.1.14
Date: Tue, 08 Dec 2026 14:10:07 +0000
Message-ID: <599307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599307
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3828)

## [CVE-2026-142096](https://tracker.security.nixos.org/suggestions/by-id/83692) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-142096))

**8.8 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:H/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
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

**Swoole before 6.1.14 and 6.2.x before 6.2.7 Redis Server Out-of-Bounds Read**
Swoole before 6.1.14 and 6.2.x before 6.2.7 contains an out-of-bounds read in php_swoole_redis_server_onReceive() that trusts unchecked RESP bulk string lengths. Unauthenticated clients can announce oversized lengths to leak adjacent worker heap memory in responses, or negative lengths to crash workers.

### References

- https://github.com/swoole/swoole-src (`product`)
- [swoole v6.2.7 Release Notes](https://github.com/swoole/swoole-src/releases/tag/v6.2.7) (`release-notes`)
- [swoole v6.1.14 Release Notes](https://github.com/swoole/swoole-src/releases/tag/v6.1.14) (`release-notes`)
- https://github.com/swoole/swoole-src/commit/bae77c64a87f76f31c86053776298a58e88aac8b (`patch`)
- https://github.com/swoole/swoole-src/commit/e42411a1556abb475e767e9a850932e79fc3bfec (`patch`)
- https://github.com/swoole/swoole-src/commit/fa79fa8a339d05c71ecd9bf52c2d333cb321e3c9 (`patch`)
- https://github.com/swoole/swoole-src/blob/v6.2.6/ext-src/swoole_redis_server.cc#L126-L145 (`technical-description`)
- [VulnCheck Advisory: Swoole before 6.1.14 and 6.2.x before 6.2.7 Redis Server Out-of-Bounds Read](https://www.vulncheck.com/advisories/swoole-before-6.1.14-and-6.2-x-before-6.2.7-redis-server-out-of-bounds-read) (`third-party-advisory`)

## [CVE-2026-142097](https://tracker.security.nixos.org/suggestions/by-id/83894) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-142097))

**8.8 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:H/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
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

**Swoole before 6.1.14 and 6.2.x before 6.2.7 Out-of-Bounds Read via Coroutine HTTP Server**
Swoole before 6.1.14 and 6.2.x before 6.2.7 contains an out-of-bounds read in onAccept() of swoole_http_server_coro.cc that mishandles requests prefixed with CRLFCRLF. Remote unauthenticated attackers can make getContent() return up to 64 KB of heap memory, leaking other connections' Authorization and Cookie headers or crashing the server.

### References

- https://github.com/swoole/swoole-src (`product`)
- [swoole v6.2.7 Release Notes](https://github.com/swoole/swoole-src/releases/tag/v6.2.7) (`release-notes`)
- [swoole v6.1.14 Release Notes](https://github.com/swoole/swoole-src/releases/tag/v6.1.14) (`release-notes`)
- https://github.com/swoole/swoole-src/commit/14d6d0b4e91952b959b14dacd1bf58d1ec24426d (`patch`)
- https://github.com/swoole/swoole-src/commit/9aa3042878c31cc29a6233bcc0a7bbe5d0e93cfc (`patch`)
- https://github.com/swoole/swoole-src/commit/b844636e7675af1791727a0b157dd2130fd4a85f (`patch`)
- https://github.com/swoole/swoole-src/blob/v6.2.6/ext-src/swoole_http_server_coro.cc#L599-L693 (`technical-description`)
- [VulnCheck Advisory: Swoole before 6.1.14 and 6.2.x before 6.2.7 Out-of-Bounds Read via Coroutine HTTP Server](https://www.vulncheck.com/advisories/swoole-before-6.1.14-and-6.2-x-before-6.2.7-out-of-bounds-read-via-coroutine-http-server) (`third-party-advisory`)

## [CVE-2026-142095](https://tracker.security.nixos.org/suggestions/by-id/83825) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-142095))

**8.7 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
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
- Modified Attack Requirement (MAT): None (N)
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

**Swoole before 6.1.14 and 6.2.x before 6.2.7 HTTP/2 Memory Leak via Repeated :path**
Swoole before 6.1.14 and 6.2.x before 6.2.7 contains a memory leak in the HTTP/2 header callback that copies each repeated :path pseudo-header without freeing the earlier value. Remote unauthenticated attackers can send HEADERS frames repeating :path via HPACK dynamic-table references to leak megabytes per request and terminate server workers.

### References

- https://github.com/swoole/swoole-src (`product`)
- [swoole v6.2.7 Release Notes](https://github.com/swoole/swoole-src/releases/tag/v6.2.7) (`release-notes`)
- [swoole v6.1.14 Release Notes](https://github.com/swoole/swoole-src/releases/tag/v6.1.14) (`release-notes`)
- https://github.com/swoole/swoole-src/commit/70c200aee420366c05d2104b769527e8c1a5b330 (`patch`)
- https://github.com/swoole/swoole-src/commit/8f81e1b44c1a926342a01c3413a6b1aa67e27ea5 (`patch`)
- https://github.com/swoole/swoole-src/commit/98b7561c30f7a5b76b36201c193c8083d84db83f (`patch`)
- https://github.com/swoole/swoole-src/blob/v6.2.6/ext-src/swoole_http2_server.cc#L1031 (`technical-description`)
- [VulnCheck Advisory: Swoole before 6.1.14 and 6.2.x before 6.2.7 HTTP/2 Memory Leak via Repeated :path](https://www.vulncheck.com/advisories/swoole-before-6.1.14-and-6.2-x-before-6.2.7-http-2-memory-leak-via-repeated-path) (`third-party-advisory`)

## Affected packages

- `phpExtensions.swoole` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+phpExtensions.swoole+in%3Atitle))
  - 6.1.8@release-26.05
- `php82Extensions.swoole` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+php82Extensions.swoole+in%3Atitle))
  - 6.1.8@release-26.05
- `php83Extensions.swoole` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+php83Extensions.swoole+in%3Atitle))
  - 6.2.3@master
  - 6.1.8@release-26.05
  - 6.2.3@release-26.11
- `php84Extensions.swoole` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+php84Extensions.swoole+in%3Atitle))
  - 6.2.3@master
  - 6.1.8@release-26.05
  - 6.2.3@release-26.11

## Affected package maintainers

@piotrkwiecinski, @Ma27, @talyz

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599307
