From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: warpgate: security issues < 0.31.1
Date: Tue, 08 Dec 2026 13:56:50 +0000
Message-ID: <599265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599265
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3791)

## [CVE-2026-146599](https://tracker.security.nixos.org/suggestions/by-id/87399) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-146599))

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

**Warpgate before 0.31.1 Resource Exhaustion via Uncapped Pending SSH Channel Opens**
Warpgate before 0.31.1 contains a resource exhaustion vulnerability that allows authenticated SSH users to grow gateway memory by opening unlimited channels while awaiting administrator approval. Attackers can loop direct-tcpip or direct-streamlocal channel opens appended to the uncapped direct_opens list until the approval timeout expires, causing denial of service.

### References

- [Warpgate v0.31.1 Release Notes](https://github.com/warp-tech/warpgate/releases/tag/v0.31.1) (`release-notes`)
- [GitHub Security Advisory (GHSA-jw77-g2vh-4p4r)](https://github.com/warp-tech/warpgate/security/advisories/GHSA-jw77-g2vh-4p4r) (`vendor-advisory`)
- https://github.com/warp-tech/warpgate/commit/341b4ef527b9aa64b4ed3a996e1f24131e7fd8db (`patch`)
- https://github.com/warp-tech/warpgate/blob/v0.31.0/warpgate-protocol-ssh/src/server/session.rs (`technical-description`)
- [VulnCheck Advisory: Warpgate before 0.31.1 Resource Exhaustion via Uncapped Pending SSH Channel Opens](https://www.vulncheck.com/advisories/warpgate-before-0.31.1-resource-exhaustion-via-uncapped-pending-ssh-channel-opens) (`third-party-advisory`)

## [CVE-2026-146598](https://tracker.security.nixos.org/suggestions/by-id/86786) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-146598))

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

**Warpgate before 0.31.1 Memory Exhaustion via RDP Dynamic Virtual Channel Reassembly**
Warpgate before 0.31.1 contains a memory exhaustion vulnerability that allows authenticated RDP clients to exhaust gateway memory by declaring oversized dynamic virtual channel messages. Attackers can open a dynamic channel, declare a total size of up to about 4 GiB in DataFirst PDUs, and keep sending data fragments that the gateway retains, exhausting host memory.

### References

- [Warpgate v0.31.1 Release Notes](https://github.com/warp-tech/warpgate/releases/tag/v0.31.1) (`release-notes`)
- [GitHub Security Advisory (GHSA-q59c-j6jj-x756)](https://github.com/warp-tech/warpgate/security/advisories/GHSA-q59c-j6jj-x756) (`exploit`, `vendor-advisory`)
- https://github.com/warp-tech/warpgate/commit/992c2a0de6cae2cd72f5406130a7e8b1ab6573e2 (`patch`)
- [VulnCheck Advisory: Warpgate before 0.31.1 Memory Exhaustion via RDP Dynamic Virtual Channel Reassembly](https://www.vulncheck.com/advisories/warpgate-before-0.31.1-memory-exhaustion-via-rdp-dynamic-virtual-channel-reassembly) (`third-party-advisory`)

## [CVE-2026-146600](https://tracker.security.nixos.org/suggestions/by-id/87068) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-146600))

**6.9 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:N/VI:N/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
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
- Modified Attack Requirement (MAT): None (N)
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

**Warpgate before 0.31.1 Unauthenticated Resource Exhaustion via SSH Public-Key Offers**
Warpgate before 0.31.1 contains a resource exhaustion vulnerability in _auth_publickey_offer that allows unauthenticated attackers to trigger database or LDAP lookups for every offered SSH public key. Attackers can send an unlimited stream of public-key offers, which bypass login protection and IP blocking, to exhaust backend database or LDAP resources.

### References

- [Warpgate v0.31.1 Release Notes](https://github.com/warp-tech/warpgate/releases/tag/v0.31.1) (`release-notes`)
- [GitHub Security Advisory (GHSA-687f-c4c8-7hh9)](https://github.com/warp-tech/warpgate/security/advisories/GHSA-687f-c4c8-7hh9) (`exploit`, `vendor-advisory`)
- https://github.com/warp-tech/warpgate/commit/24b1096d60172f0b47ce8cac7f3e17490d8f4c4e (`patch`)
- https://github.com/warp-tech/warpgate/commit/f8f017e47b869313c54ad3e8e11d192d16f0523a (`patch`)
- https://github.com/warp-tech/warpgate/blob/v0.31.0/warpgate-protocol-ssh/src/server/session.rs (`technical-description`)
- [VulnCheck Advisory: Warpgate before 0.31.1 Unauthenticated Resource Exhaustion via SSH Public-Key Offers](https://www.vulncheck.com/advisories/warpgate-before-0.31.1-unauthenticated-resource-exhaustion-via-ssh-public-key-offers) (`third-party-advisory`)

## [CVE-2026-146597](https://tracker.security.nixos.org/suggestions/by-id/87264) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-146597))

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

**Warpgate before 0.31.1 Memory Exhaustion via RDP Static Virtual Channel Reassembly**
Warpgate before 0.31.1 contains a memory exhaustion vulnerability that allows authenticated RDP clients to exhaust gateway memory by abusing unbounded static virtual channel message reassembly. Attackers can send first-chunk PDUs declaring lengths up to about 4 GiB, or compressed chunks, without the final chunk to deny service to other users.

### References

- [Warpgate v0.31.1 Release Notes](https://github.com/warp-tech/warpgate/releases/tag/v0.31.1) (`release-notes`)
- [GitHub Security Advisory (GHSA-r86f-pgmf-4c7f)](https://github.com/warp-tech/warpgate/security/advisories/GHSA-r86f-pgmf-4c7f) (`vendor-advisory`)
- https://github.com/warp-tech/warpgate/commit/992c2a0de6cae2cd72f5406130a7e8b1ab6573e2 (`patch`)
- [VulnCheck Advisory: Warpgate before 0.31.1 Memory Exhaustion via RDP Static Virtual Channel Reassembly](https://www.vulncheck.com/advisories/warpgate-before-0.31.1-memory-exhaustion-via-rdp-static-virtual-channel-reassembly) (`third-party-advisory`)

## Affected packages

- `warpgate` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+warpgate+in%3Atitle))
  - 0.30.6@master
  - 0.30.6@release-26.05
  - 0.30.6@release-26.11

## Affected package maintainers

@alemonmk

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599265
