From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: elasticsearch: security issues <= 8.19.22
Date: Wed, 02 Dec 2026 14:10:22 +0000
Message-ID: <596618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596618
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3761)

## [CVE-2025-15709](https://tracker.security.nixos.org/suggestions/by-id/82560) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2025-15709))

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Memory Allocation with Excessive Size Value in Elasticsearch ES|QL Leading to Denial of Service**
An issue was discovered in Elasticsearch where a specific ES|QL function does not properly control memory allocation. An authenticated user could submit a specially crafted query that causes excessive memory allocation, leading to an out-of-memory error and a denial of service condition.

### References

- https://discuss.elastic.co/t/392134 (`vendor-advisory`)

## [CVE-2026-141144](https://tracker.security.nixos.org/suggestions/by-id/82803) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-141144))

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Integer Overflow in Elasticsearch SQL INSERT Result-size Validation**
An integer overflow vulnerability in Elasticsearch SQL INSERT string processing can bypass the result-size limit and lead to denial of service. An authenticated user able to execute SQL queries can supply specially crafted string-length arguments that overflow the size calculation before allocation. This can cause excessive memory allocation and terminate the Elasticsearch process.

### References

- https://discuss.elastic.co/t/392159 (`vendor-advisory`)

## [CVE-2026-141150](https://tracker.security.nixos.org/suggestions/by-id/82719) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-141150))

**5.3 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:L/UI:N/S:U/C:H/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Elasticsearch Point-in-Time Authorization Bypass**
An authorization bypass vulnerability in Elasticsearch allows an authenticated user with read access to an index to manipulate a Point-in-Time (PIT) identifier. A crafted identifier can combine an authorized shard identifier with a reader context from another index, bypassing the required shard-consistency check and returning documents the user is not authorized to read. This advisory covers the unauthorized-read path.

### References

- https://discuss.elastic.co/t/392140 (`vendor-advisory`)

## [CVE-2025-15710](https://tracker.security.nixos.org/suggestions/by-id/83018) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2025-15710))

**4.9 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:H/UI:N/S:U/C:H/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): High (H)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): High (H)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Elasticsearch Arbitrary File Read via Malicious Machine Learning Model**
An issue was discovered in Elasticsearch where a specially crafted machine learning model could read files accessible to the machine learning native inference process. An authenticated attacker with the manage_ml privilege could upload and deploy a malicious trained model and invoke inference to read files outside their authorized model access, potentially exposing sensitive information within the operating-system permissions of the inference process.

### References

- https://discuss.elastic.co/t/392135 (`vendor-advisory`)

## [CVE-2026-139851](https://tracker.security.nixos.org/suggestions/by-id/83139) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-139851))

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

**Document-level Security Bypass in Elasticsearch Transform Configuration Migration**
Incorrect authorization in Elasticsearch transform configuration migration can bypass document-level security. An automatic migration of a transform configuration can drop the stored security headers associated with the transform. Subsequent source searches can run without the original user's document-level restrictions, allowing a user who can access the transform destination to obtain source documents they are not authorized to read.

### References

- https://discuss.elastic.co/t/392139 (`vendor-advisory`)

## [CVE-2026-119150](https://tracker.security.nixos.org/suggestions/by-id/82970) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-119150))

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Uncontrolled Recursion in Elasticsearch Leading to Denial of Service**
An issue was discovered in Elasticsearch where a specially crafted search query can drive uncontrolled recursion in a specific internal component. An authenticated user with read access can submit a query that exhausts the available thread stack memory. This results in a fatal error that abruptly terminates the node process, leading to a denial of service.

### References

- https://discuss.elastic.co/t/392158 (`vendor-advisory`)

## Affected packages

- `elasticsearch` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+elasticsearch+in%3Atitle))
  - 7.17.27@master
  - 7.17.27@release-26.05
  - 7.17.27@release-26.11
- `elasticsearch7` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+elasticsearch7+in%3Atitle))
  - 7.17.27@master
  - 7.17.27@release-26.05
  - 7.17.27@release-26.11

## Affected package maintainers

@basvandijk

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/596618
