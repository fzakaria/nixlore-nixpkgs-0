From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Freeipa: ipa: freeipa: unrestricted secret-attribute search grant permits authenticated value reconstruction
Date: Wed, 02 Dec 2026 14:30:54 +0000
Message-ID: <596634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596634
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3770)

## [CVE-2026-115423](https://tracker.security.nixos.org/suggestions/by-id/82604) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-115423))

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

**Freeipa: ipa: freeipa: unrestricted secret-attribute search grant permits authenticated value reconstruction**
A flaw was found in FreeIPA. An access control instruction (ACI) intended to allow presence-checking on password and Kerberos principal-key attributes grants unrestricted SEARCH rights on userPassword and krbPrincipalKey to all authenticated users. Because the SEARCH right in 389 Directory Server permits any filter type including explicit ordering filters, an ordinary authenticated user can reconstruct stored credential verifiers and encrypted principal-key
records byte-by-byte without requiring Virtual List View access.

### References

- [RHBZ#2558787](https://bugzilla.redhat.com/show_bug.cgi?id=2558787) (`issue-tracking`, `x_refsource_REDHAT`)
- https://access.redhat.com/security/cve/CVE-2026-115423 (`vdb-entry`, `x_refsource_REDHAT`)

### Additional comment
```
https://www.freeipa.org/release-notes/4-13-7.html
```
## Affected packages

- `freeipa` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+freeipa+in%3Atitle))
  - 4.13.1@master
  - 4.12.5@release-26.05
  - 4.13.1@release-26.11

## Affected package maintainers

@s1341, @benley

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/596634
