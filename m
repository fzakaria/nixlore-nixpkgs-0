From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Librelp: certificate validation bypass in certvalid tls authentication mode
Date: Fri, 27 Nov 2026 13:58:36 +0000
Message-ID: <594147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/594147
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3683)

## [CVE-2026-132888](https://tracker.security.nixos.org/suggestions/by-id/79432) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-132888))

**7.5 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**Librelp: certificate validation bypass in certvalid tls authentication mode**
A flaw was found in librelp. When configured to use Transport Layer Security (TLS) with certificate validation and the GnuTLS driver, the library fails to verify the peer certificate chain. A remote, unauthenticated attacker can exploit this issue by presenting an invalid or self-signed certificate, allowing them to bypass authentication and act as a trusted log source or collector.

### References

- https://access.redhat.com/security/cve/CVE-2026-132888 (`vdb-entry`, `x_refsource_REDHAT`)
- [RHBZ#2576326](https://bugzilla.redhat.com/show_bug.cgi?id=2576326) (`issue-tracking`, `x_refsource_REDHAT`)
- https://github.com/rsyslog/librelp/commit/b4a66f3a349e5e6a09ec638f81fe901f696c9f34

## Affected packages

- `librelp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+librelp+in%3Atitle))
  - 1.12.0@master
  - 1.12.0@release-26.05
  - 1.12.0@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/594147
