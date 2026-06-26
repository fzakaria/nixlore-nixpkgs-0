From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pdns-recursor: security issues < 5.4.3
Date: Fri, 26 Jun 2026 10:34:23 +0000
Message-ID: <535577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535577
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1992)

## [CVE-2026-42389](https://nvd.nist.gov/vuln/detail/CVE-2026-42389)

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

**Reject more queries with invalid header values**
This fix provides extra hardening for the 5.4.x branch by doing extra validation of incoming answers from authoritative servers.

### References

- https://docs.powerdns.com/recursor/security-advisories/powerdns-advisory-powerdns-2026-08.html

### Affected packages

- `pdns-recursor` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pdns-recursor+in%3Atitle+-%3E+in%3Atitle))
  - 5.4.1@nixos-26.05
  - 5.4.1@nixos-unstable
Affected package maintainers: cc @rnhmjoj

## [CVE-2026-33612](https://nvd.nist.gov/vuln/detail/CVE-2026-33612)

**7.5 HIGH** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:C/C:N/I:H/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): Low (L)

**ZoneToCache can poison the cache**
A malicious authoritative server can send a crafted zone via the ZoneToCache function that leads to cache poisoning.

### References

- https://docs.powerdns.com/recursor/security-advisories/powerdns-advisory-powerdns-2026-08.html

### Affected packages

- `pdns-recursor` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pdns-recursor+in%3Atitle+-%3E+in%3Atitle))
  - 5.4.1@nixos-26.05
  - 5.4.1@nixos-unstable
Affected package maintainers: cc @rnhmjoj

## [CVE-2026-40012](https://nvd.nist.gov/vuln/detail/CVE-2026-40012)

**5.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Information about ECS zero scoped answers might leak to clients that use a specific ECS**
ECS zero scoped answers are stored in the packet cache while they should not. This impacts only configurations that have ECS enabled;

### References

- https://docs.powerdns.com/recursor/security-advisories/powerdns-advisory-powerdns-2026-08.html

### Affected packages

- `pdns-recursor` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pdns-recursor+in%3Atitle+-%3E+in%3Atitle))
  - 5.4.1@nixos-26.05
  - 5.4.1@nixos-unstable
Affected package maintainers: cc @rnhmjoj

## [CVE-2026-42387](https://nvd.nist.gov/vuln/detail/CVE-2026-42387)

**5.9 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Insufficient input validation in ZoneToCache**
A malicious authoritative server can send a crafted zone via the ZoneToCache function that leads to a crash of the Recursor due to insuffcient input validation.

### References

- https://docs.powerdns.com/recursor/security-advisories/powerdns-advisory-powerdns-2026-08.html

### Affected packages

- `pdns-recursor` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pdns-recursor+in%3Atitle+-%3E+in%3Atitle))
  - 5.4.1@nixos-26.05
  - 5.4.1@nixos-unstable
Affected package maintainers: cc @rnhmjoj

## [CVE-2026-42388](https://nvd.nist.gov/vuln/detail/CVE-2026-42388)

**5.9 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Missing input validation for catalog zones**
Incomplete validation of the SOA record present in a catalog zone might lead to a crash.

### References

- https://docs.powerdns.com/recursor/security-advisories/powerdns-advisory-powerdns-2026-08.html

### Affected packages

- `pdns-recursor` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pdns-recursor+in%3Atitle+-%3E+in%3Atitle))
  - 5.4.1@nixos-26.05
  - 5.4.1@nixos-unstable
Affected package maintainers: cc @rnhmjoj

## [CVE-2026-42390](https://nvd.nist.gov/vuln/detail/CVE-2026-42390)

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

**ZONEMD validation can be bypassed**
An invalid zone might pass ZONEMD validation while it should not. This is only relevant if ZoneToCache is configured with ZONEMD validation.

### References

- https://docs.powerdns.com/recursor/security-advisories/powerdns-advisory-powerdns-2026-08.html

### Affected packages

- `pdns-recursor` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pdns-recursor+in%3Atitle+-%3E+in%3Atitle))
  - 5.4.1@nixos-26.05
  - 5.4.1@nixos-unstable
Affected package maintainers: cc @rnhmjoj

## [CVE-2026-52690](https://nvd.nist.gov/vuln/detail/CVE-2026-52690)

**5.9 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Spoofed answers can mark an authoritative non-EDNS capable**
Spoofing replies to Recursor might mark an IP of an authoritative server as not supporting EDNS, causing valdiation of DNSSEC records served by that server to fail.

### References

- https://docs.powerdns.com/recursor/security-advisories/powerdns-advisory-powerdns-2026-08.html

### Affected packages

- `pdns-recursor` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pdns-recursor+in%3Atitle+-%3E+in%3Atitle))
  - 5.4.1@nixos-26.05
  - 5.4.1@nixos-unstable
Affected package maintainers: cc @rnhmjoj

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/535577
