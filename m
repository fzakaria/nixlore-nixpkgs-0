From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Corosync-qdevice: pre-authentication memory leaks, double free and heap over-read in message parsing
Date: Tue, 08 Dec 2026 14:15:00 +0000
Message-ID: <599329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599329
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3847)

## [CVE-2026-137818](https://tracker.security.nixos.org/suggestions/by-id/84435) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-137818))

**5.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**Corosync-qdevice: pre-authentication memory leaks, double free and heap over-read in message parsing**
A flaw was found in corosync-qdevice. An unauthenticated remote attacker can cause a Denial of Service (DoS) by sending malformed or repeated network messages to the corosync-qnetd daemon before a TLS (Transport Layer Security) connection is established. Flaws in message decoding and memory management lead to memory leaks and memory corruption, causing excessive resource exhaustion or service crashes.

### References

- [RHBZ#2585385](https://bugzilla.redhat.com/show_bug.cgi?id=2585385) (`issue-tracking`, `x_refsource_REDHAT`)
- https://access.redhat.com/security/cve/CVE-2026-137818 (`x_refsource_REDHAT`, `vdb-entry`)

## Affected packages

- `corosync-qdevice` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+corosync-qdevice+in%3Atitle))
  - 3.0.4@master
  - 3.0.4@release-26.05
  - 3.0.4@release-26.11

## Affected package maintainers

@x123

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599329
