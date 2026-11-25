From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rsyslog: rsyslog: out-of-bounds read in weekday formatting
Date: Wed, 25 Nov 2026 07:44:19 +0000
Message-ID: <592883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/592883
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3611)

## [CVE-2026-129837](https://tracker.security.nixos.org/suggestions/by-id/77760) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-129837))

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

**Rsyslog: rsyslog: out-of-bounds read in weekday formatting**
A flaw was found in rsyslog. A remote, unauthenticated attacker can cause a Denial of Service (DoS) by sending a specially crafted log message with an unusual timestamp. When the service processes this message using weekday formatting templates, an out-of-bounds memory read occurs, causing the application to crash.

### References

- https://access.redhat.com/security/cve/CVE-2026-129837 (`vdb-entry`, `x_refsource_REDHAT`)
- [RHBZ#2579411](https://bugzilla.redhat.com/show_bug.cgi?id=2579411) (`issue-tracking`, `x_refsource_REDHAT`)
- http://www.openwall.com/lists/oss-security/2026/11/17/13
- http://www.openwall.com/lists/oss-security/2026/11/17/8

## Affected packages

- `rsyslog` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rsyslog+in%3Atitle))
  - 8.2610.0@master
  - 8.2610.0@release-26.05
- `rsyslog-light` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rsyslog-light+in%3Atitle))
  - 8.2610.0@master
  - 8.2610.0@release-26.05

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/592883
