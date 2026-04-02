From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Corosync: corosync: denial of service via integer overflow in join message validation
Date: Thu, 02 Apr 2026 06:41:11 +0000
Message-ID: <505921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505921
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-35092](https://nvd.nist.gov/vuln/detail/CVE-2026-35092)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0943)
- affected package maintainers: cc @ryantm, @montag451

## Description

A flaw was found in Corosync. An integer overflow vulnerability in Corosync's join message sanity validation allows a remote, unauthenticated attacker to send crafted User Datagram Protocol (UDP) packets. This can cause the service to crash, leading to a denial of service. This vulnerability specifically affects Corosync deployments configured to use totemudp/totemudpu mode.

## References

- https://access.redhat.com/security/cve/CVE-2026-35092 (`x_refsource_REDHAT`, `vdb-entry`)
- https://bugzilla.redhat.com/show_bug.cgi?id=2453169
- [RHBZ#2453814](https://bugzilla.redhat.com/show_bug.cgi?id=2453814) (`issue-tracking`, `x_refsource_REDHAT`)

**7.5 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)

Affected packages
- `corosync` (3.1.9@nixos-25.11, 3.1.9@nixos-unstable)

## Additional comment
```
No upstream fix (2026-04-02)

RH tracking issue: https://bugzilla.redhat.com/show_bug.cgi?id=2453169
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/505921
