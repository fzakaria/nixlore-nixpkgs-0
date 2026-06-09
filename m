From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Samba: denial of service against ad dc wins server
Date: Tue, 09 Jun 2026 08:05:18 +0000
Message-ID: <529810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529810
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1884)

## [CVE-2026-3238](https://nvd.nist.gov/vuln/detail/CVE-2026-3238)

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

**Samba: denial of service against ad dc wins server**
A flaw was found in Samba’s WINS server component when running as an Active Directory Domain Controller. The WINS protocol handlers for certain request types did not properly validate incoming packets, allowing an unauthenticated remote attacker to trigger a NULL pointer dereference and crash the WINS service using specially crafted UDP packets.

### References

- https://access.redhat.com/security/cve/CVE-2026-3238 (`vdb-entry`, `x_refsource_REDHAT`)
- [RHBZ#2486176](https://bugzilla.redhat.com/show_bug.cgi?id=2486176) (`issue-tracking`, `x_refsource_REDHAT`)
- https://www.samba.org/samba/security/CVE-2026-3238.html

### Affected packages

- `samba` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+samba+in%3Atitle+-%3E+in%3Atitle))
  - 4.23.5@nixos-26.05
  - 4.23.5@nixos-unstable
- `samba4` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+samba4+in%3Atitle+-%3E+in%3Atitle))
  - 4.23.5@nixos-26.05
  - 4.23.5@nixos-unstable
- `sambaFull` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+sambaFull+in%3Atitle+-%3E+in%3Atitle))
  - 4.23.5@nixos-26.05
  - 4.23.5@nixos-unstable
- `samba4Full` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+samba4Full+in%3Atitle+-%3E+in%3Atitle))
  - 4.23.5@nixos-26.05
  - 4.23.5@nixos-unstable

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/529810
