From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openshell: security issues =< 0.0.66
Date: Thu, 19 Nov 2026 11:03:04 +0000
Message-ID: <590366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590366
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3528)

## [CVE-2026-100974](https://tracker.security.nixos.org/suggestions/by-id/73944) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-100974))

**6.7 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:H/UI:N/S:U/C:H/I:H/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): High (H)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): High (H)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): Low (L)

**NVIDIA OpenShell for Linux contains a vulnerability in the sandbox …**
NVIDIA OpenShell for Linux contains a vulnerability in the sandbox SSH authentication component where a remote attacker with high privileges could gain unauthorized access to other sandboxes by using an SSH handshake secret shared across sandboxes. A successful exploit of this vulnerability might lead to information disclosure, data tampering, and denial of service.

### References

- https://nvd.nist.gov/vuln/detail/CVE-2026-100974
- https://www.cve.org/CVERecord?id=CVE-2026-100974
- https://github.com/NVIDIA/product-security/tree/main/2026/5929

### Additional comment
```
Needs something for stable
```
## [CVE-2026-100976](https://tracker.security.nixos.org/suggestions/by-id/74529) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-100976))

**5.2 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:L/UI:N/S:C/C:L/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**NVIDIA OpenShell for Linux contains a vulnerability in Kubernetes network …**
NVIDIA OpenShell for Linux contains a vulnerability in Kubernetes network policy enforcement where a local attacker with low privileges could cause the proxy to attribute network traffic to a different process due to TCP source-port identity confusion, allowing the attacker to bypass process-based network policy restrictions. A successful exploit of this vulnerability might lead to information disclosure and data tampering.

### References

- https://nvd.nist.gov/vuln/detail/CVE-2026-100976
- https://www.cve.org/CVERecord?id=CVE-2026-100976
- https://github.com/NVIDIA/product-security/tree/main/2026/5929

### Additional comment
```
Needs something for stable
```
## [CVE-2026-100975](https://tracker.security.nixos.org/suggestions/by-id/74380) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-100975))

**7.6 HIGH** | CVSS:3.1/AV:A/AC:L/PR:L/UI:N/S:C/C:H/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Adjacent (A)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Adjacent (A)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**NVIDIA OpenShell for Linux contains a vulnerability in the Kubernetes …**
NVIDIA OpenShell for Linux contains a vulnerability in the Kubernetes sandbox SSH authentication configuration where a local attacker with low privileges could obtain sensitive authentication information by accessing an SSH handshake secret stored in a plaintext environment variable and reuse the shared secret to gain unauthorized access to other sandboxes. A successful exploit of this vulnerability might lead to information disclosure, data tampering, and denial of service.

### References

- https://nvd.nist.gov/vuln/detail/CVE-2026-100975
- https://www.cve.org/CVERecord?id=CVE-2026-100975
- https://github.com/NVIDIA/product-security/tree/main/2026/5929

### Additional comment
```
Needs something for stable
```
## [CVE-2026-100977](https://tracker.security.nixos.org/suggestions/by-id/73500) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-100977))

**7.5 HIGH** | CVSS:3.1/AV:L/AC:H/PR:L/UI:N/S:C/C:H/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**NVIDIA OpenShell for Linux contains a vulnerability in L7 REST …**
NVIDIA OpenShell for Linux contains a vulnerability in L7 REST policy enforcement where a local attacker with low privileges could exploit inconsistent HTTP interpretation by using cleartext HTTP/2 (h2c) over an HTTP CONNECT tunnel to bypass policy restrictions. A successful exploit of this vulnerability might lead to information disclosure and data tampering.

### References

- https://nvd.nist.gov/vuln/detail/CVE-2026-100977
- https://www.cve.org/CVERecord?id=CVE-2026-100977
- https://github.com/NVIDIA/product-security/tree/main/2026/5929

### Additional comment
```
Needs something for stable
```
## [CVE-2026-100973](https://tracker.security.nixos.org/suggestions/by-id/74475) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-100973))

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

**NVIDIA OpenShell for Linux contains a vulnerability in L7 policy …**
NVIDIA OpenShell for Linux contains a vulnerability in L7 policy enforcement for HTTP CONNECT tunnels where a local attacker with low privileges could cause a protection mechanism failure by using nonstandard HTTP methods to bypass policy restrictions. A successful exploit of this vulnerability might lead to information disclosure and data tampering.

### References

- https://nvd.nist.gov/vuln/detail/CVE-2026-100973
- https://www.cve.org/CVERecord?id=CVE-2026-100973
- https://github.com/NVIDIA/product-security/tree/main/2026/5929

### Additional comment
```
Needs something for stable
```
## Affected packages

- `openshell` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openshell+in%3Atitle))
  - 0.0.116@master
  - 0.0.36@release-26.05

## Affected package maintainers

@wishstudio

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/590366
