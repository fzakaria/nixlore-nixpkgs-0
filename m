From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: busybox: security issues 2026-09-24
Date: Thu, 24 Sep 2026 08:51:22 +0000
Message-ID: <566430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/566430
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2729)

## [CVE-2026-88831](https://nvd.nist.gov/vuln/detail/CVE-2026-88831)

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

**Busybox: busybox: httpd silently fails open when ip deny rules contain invalid cidr prefix lengths**
BusyBox httpd IP deny rules with invalid CIDR prefix lengths fail open, leaving a parsed IP with a zeroed mask so the rule matches no clients.

### References

- https://access.redhat.com/security/cve/CVE-2026-88831 (`vdb-entry`, `x_refsource_REDHAT`)
- [RHBZ#2531346](https://bugzilla.redhat.com/show_bug.cgi?id=2531346) (`issue-tracking`, `x_refsource_REDHAT`)

### Affected packages

- `busybox` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+busybox+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @andir, @alyssais, @TethysSvensson, @balsoft, @pyrox0

### Additional comment
```
https://github.com/vda-linux/busybox_mirror/commit/339e3c62f5bcf252839c8abca5325f48a22f21aa
```
## [CVE-2026-88840](https://nvd.nist.gov/vuln/detail/CVE-2026-88840)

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

**Busybox: busybox: tls ssl_server reads one byte out of bounds when parsing truncated clienthello**
BusyBox TLS get_client_hello() reads past the end of the input buffer when parsing a truncated ClientHello message.

### References

- https://access.redhat.com/security/cve/CVE-2026-88840 (`x_refsource_REDHAT`, `vdb-entry`)
- [RHBZ#2531354](https://bugzilla.redhat.com/show_bug.cgi?id=2531354) (`issue-tracking`, `x_refsource_REDHAT`)

### Affected packages

- `busybox` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+busybox+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @andir, @alyssais, @TethysSvensson, @balsoft, @pyrox0

### Additional comment
```
https://github.com/vda-linux/busybox_mirror/commit/e97224f8fbad11a4d00feaec3391c27ed773f147
```
## [CVE-2026-88830](https://nvd.nist.gov/vuln/detail/CVE-2026-88830)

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

**Busybox: busybox: tls montgomery reduction allocates bytes instead of digits, causing a pre-auth heap buffer overflow**
A unit confusion in BusyBox TLS Montgomery reduction buffer allocation causes a pre-authentication heap buffer overflow when processing a crafted ClientKeyExchange message.

### References

- https://access.redhat.com/security/cve/CVE-2026-88830 (`x_refsource_REDHAT`, `vdb-entry`)
- [RHBZ#2531344](https://bugzilla.redhat.com/show_bug.cgi?id=2531344) (`issue-tracking`, `x_refsource_REDHAT`)

### Affected packages

- `busybox` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+busybox+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @andir, @alyssais, @TethysSvensson, @balsoft, @pyrox0

### Additional comment
```
https://github.com/vda-linux/busybox_mirror/commit/89ac82774f90e270d04ed5299e5cf05dfbc314c1
```
## [CVE-2026-88839](https://nvd.nist.gov/vuln/detail/CVE-2026-88839)

**6.7 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:H/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): High (H)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): High (H)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Busybox: busybox: passwd/group parser writes heap pointers out of bounds due to stale tokenize() endpoint**
BusyBox passwd/group tokenize() references a stale endpoint pointer after trimming, causing an out-of-bounds write of heap pointers.

### References

- https://access.redhat.com/security/cve/CVE-2026-88839 (`x_refsource_REDHAT`, `vdb-entry`)
- [RHBZ#2531353](https://bugzilla.redhat.com/show_bug.cgi?id=2531353) (`issue-tracking`, `x_refsource_REDHAT`)

### Affected packages

- `busybox` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+busybox+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @andir, @alyssais, @TethysSvensson, @balsoft, @pyrox0

### Additional comment
```
https://github.com/vda-linux/busybox_mirror/commit/c2dec52d37380d27d89827cf01a770f6b3b04e3a
```
## [CVE-2026-88837](https://nvd.nist.gov/vuln/detail/CVE-2026-88837)

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:H/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Busybox: busybox: httpd misidentifies yescrypt password hashes as plaintext, inverting authentication**
BusyBox httpd treats yescrypt ($y$) password hashes as plaintext during Basic Authentication, inverting the authentication check.

### References

- https://access.redhat.com/security/cve/CVE-2026-88837 (`x_refsource_REDHAT`, `vdb-entry`)
- [RHBZ#2531351](https://bugzilla.redhat.com/show_bug.cgi?id=2531351) (`issue-tracking`, `x_refsource_REDHAT`)

### Affected packages

- `busybox` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+busybox+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @andir, @alyssais, @TethysSvensson, @balsoft, @pyrox0

### Additional comment
```
Patch (most likely): https://github.com/vda-linux/busybox_mirror/commit/9f5cbdcaa5972d58503c59cd0da13da1e5bb272b
```
## [CVE-2026-88832](https://nvd.nist.gov/vuln/detail/CVE-2026-88832)

**7.3 HIGH** | CVSS:3.1/AV:L/AC:L/PR:L/UI:R/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Busybox: busybox: romfs volume id parsing performs unbounded memcpy into fixed-size label buffer, causing heap overflow**
BusyBox romfs volume ID parsing uses unbounded strlen on attacker-controlled metadata, causing a heap buffer overflow when processing crafted filesystem images.

### References

- https://access.redhat.com/security/cve/CVE-2026-88832 (`vdb-entry`, `x_refsource_REDHAT`)
- [RHBZ#2531345](https://bugzilla.redhat.com/show_bug.cgi?id=2531345) (`issue-tracking`, `x_refsource_REDHAT`)

### Affected packages

- `busybox` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+busybox+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @andir, @alyssais, @TethysSvensson, @balsoft, @pyrox0

### Additional comment
```
Patch: https://github.com/vda-linux/busybox_mirror/commit/9073c1d15c9953c6f1e39145815fc5dccfa6081c
```
## [CVE-2026-88835](https://nvd.nist.gov/vuln/detail/CVE-2026-88835)

**6.1 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:L/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Busybox: busybox: dpkg read_package_field() steps past nul terminator, causing out-of-bounds read on malformed .deb packages**
BusyBox dpkg read_package_field() steps past a NUL terminator on malformed .deb packages, causing an out-of-bounds heap read.

### References

- https://access.redhat.com/security/cve/CVE-2026-88835 (`vdb-entry`, `x_refsource_REDHAT`)
- [RHBZ#2531349](https://bugzilla.redhat.com/show_bug.cgi?id=2531349) (`issue-tracking`, `x_refsource_REDHAT`)

### Affected packages

- `busybox` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+busybox+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @andir, @alyssais, @TethysSvensson, @balsoft, @pyrox0

### Additional comment
```
Patches: https://github.com/vda-linux/busybox_mirror/commit/e2c5cc04206008acc82d28dac4fcb1963e8f0acf, https://github.com/vda-linux/busybox_mirror/commit/43a9d7d31560ad4e9d6a341207b1aa191cb9b0db, https://github.com/vda-linux/busybox_mirror/commit/f5a4a02a157e250d28976e2ba4ea61a2fa7eb51f
```
# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/566430
