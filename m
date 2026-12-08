From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: consul: security issues < 2.1.1
Date: Tue, 08 Dec 2026 14:05:20 +0000
Message-ID: <599288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599288
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3812)

## [CVE-2026-135251](https://tracker.security.nixos.org/suggestions/by-id/83434) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-135251))

**5.4 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:N/I:L/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): Low (L)

**Consul vulnerable to unauthorized modification of peer-imported catalog data**
HashiCorp Consul Community Edition and Consul Enterprise are vulnerable to an authorization bypass in the transaction API that may allow a local ACL token to modify or delete catalog objects imported from a peered cluster. This may disrupt service discovery and routing for imported services in the affected cluster. This vulnerability (CVE-2026-135251) is fixed in Consul Community Edition 2.1.1 and Consul Enterprise 2.1.1 and 1.21.20.

### References

- https://discuss.hashicorp.com/t/hcsec-2026-63-consul-vulnerable-to-unauthorized-modification-of-peer-imported-catalog-data/78818

## [CVE-2026-135265](https://tracker.security.nixos.org/suggestions/by-id/83389) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-135265))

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

**Consul vulnerable to denial of service in server RPC transaction endpoint**
HashiCorp Consul Community Edition and Consul Enterprise up to 2.1.0 are vulnerable to a denial of service in the server RPC transaction endpoint that may allow a malformed transaction request to crash Consul servers. The endpoint also did not consistently enforce ACL authorization for every operation type it accepts. This vulnerability (CVE-2026-135265) is fixed in Consul Community Edition 2.1.1 and Consul Enterprise 2.1.1 and 1.21.20.

### References

- https://discuss.hashicorp.com/t/hcsec-2026-61-consul-vulnerable-to-denial-of-service-in-server-rpc-transaction-endpoint/78816

## [CVE-2026-135255](https://tracker.security.nixos.org/suggestions/by-id/83763) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-135255))

**5.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Consul vulnerable to authorization bypass in HTTP resource API**
HashiCorp Consul Community Edition and Consul Enterprise 1.17.0 up to 2.1.0 are vulnerable to an authorization bypass in the HTTP resource API. The {{block_endpoints}} and {{allow_write_http_from}} agent settings were not applied to this API, which may allow a client to write or delete resources from network locations that the operator intended to restrict. This vulnerability (CVE-2026-135255) is fixed in Consul Community Edition 2.1.1 and Consul Enterprise 2.1.1 and 1.21.20.

### References

- https://discuss.hashicorp.com/t/hcsec-2026-61-consul-vulnerable-to-authorization-bypass-in-http-resource-api/78817

## Affected packages

- `consul` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+consul+in%3Atitle))
  - 2.1.0@master
  - 2.1.0@release-26.05
  - 2.1.0@release-26.11

## Affected package maintainers

@nh2, @techknowlogick, @vdemeester

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599288
