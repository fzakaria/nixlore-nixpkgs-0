From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openssh: security issues < 10.4
Date: Thu, 09 Jul 2026 08:42:43 +0000
Message-ID: <539863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539863
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2096)

## [CVE-2026-59998](https://nvd.nist.gov/vuln/detail/CVE-2026-59998)

**4.8 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:L/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**sshd in OpenSSH before 10.4 has an undocumented security-relevant behavior: …**
sshd in OpenSSH before 10.4 has an undocumented security-relevant behavior: GSSAPIStrictAcceptorCheck has no value if the server is in Windows Active Directory.

### References

- https://www.openwall.com/lists/oss-security/2026/07/06/5
- https://marc.info/?l=openssh-unix-dev&m=178333966933090&w=2
- https://www.openssh.org/releasenotes.html#10.4p1

### Affected packages

- `openssh` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssh+in%3Atitle+-%3E+in%3Atitle))
  - 10.3p1@nixos-26.05
  - 10.3p1@nixos-unstable
- `openssh_hpn` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssh_hpn+in%3Atitle+-%3E+in%3Atitle))
  - 10.3p1@nixos-26.05
  - 10.3p1@nixos-unstable
- `openssh_gssapi` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssh_gssapi+in%3Atitle+-%3E+in%3Atitle))
  - 10.3p1@nixos-26.05
  - 10.3p1@nixos-unstable
- `opensshWithKerberos` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+opensshWithKerberos+in%3Atitle+-%3E+in%3Atitle))
  - 10.3p1@nixos-26.05
  - 10.3p1@nixos-unstable
- `openssh_hpnWithKerberos` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssh_hpnWithKerberos+in%3Atitle+-%3E+in%3Atitle))
  - 10.3p1@nixos-26.05
  - 10.3p1@nixos-unstable
Affected package maintainers: cc @numinit, @pyrox0, @philiptaron, @andir, @helsinki-Jo, @balsoft, @dasJ, @infinisil, @wahjava

## [CVE-2026-59999](https://nvd.nist.gov/vuln/detail/CVE-2026-59999)

**5.9 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:N/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**In sshd in OpenSSH before 10.4, DisableForwarding=yes was supposed to …**
In sshd in OpenSSH before 10.4, DisableForwarding=yes was supposed to take precedence over PermitTunnel=yes, but did not.

### References

- https://www.openwall.com/lists/oss-security/2026/07/06/5
- https://marc.info/?l=openssh-unix-dev&m=178333966933090&w=2
- https://www.openssh.org/releasenotes.html#10.4p1

### Affected packages

- `openssh` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssh+in%3Atitle+-%3E+in%3Atitle))
  - 10.3p1@nixos-26.05
  - 10.3p1@nixos-unstable
- `openssh_hpn` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssh_hpn+in%3Atitle+-%3E+in%3Atitle))
  - 10.3p1@nixos-26.05
  - 10.3p1@nixos-unstable
- `openssh_gssapi` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssh_gssapi+in%3Atitle+-%3E+in%3Atitle))
  - 10.3p1@nixos-26.05
  - 10.3p1@nixos-unstable
- `opensshWithKerberos` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+opensshWithKerberos+in%3Atitle+-%3E+in%3Atitle))
  - 10.3p1@nixos-26.05
  - 10.3p1@nixos-unstable
- `openssh_hpnWithKerberos` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssh_hpnWithKerberos+in%3Atitle+-%3E+in%3Atitle))
  - 10.3p1@nixos-26.05
  - 10.3p1@nixos-unstable
Affected package maintainers: cc @numinit, @pyrox0, @philiptaron, @andir, @helsinki-Jo, @balsoft, @dasJ, @infinisil, @wahjava

## [CVE-2026-60002](https://nvd.nist.gov/vuln/detail/CVE-2026-60002)

**7.7 HIGH** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:H/I:H/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): Low (L)

**ssh in OpenSSH before 10.4 can have a use-after-free when …**
ssh in OpenSSH before 10.4 can have a use-after-free when a server changes its host key during a key re-exchange. (This outcome occurs only on the client side.)

### References

- https://www.openwall.com/lists/oss-security/2026/07/06/5
- https://marc.info/?l=openssh-unix-dev&m=178333966933090&w=2
- https://www.openssh.org/releasenotes.html#10.4p1

### Affected packages

- `openssh` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssh+in%3Atitle+-%3E+in%3Atitle))
  - 10.3p1@nixos-26.05
  - 10.3p1@nixos-unstable
- `openssh_hpn` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssh_hpn+in%3Atitle+-%3E+in%3Atitle))
  - 10.3p1@nixos-26.05
  - 10.3p1@nixos-unstable
- `openssh_gssapi` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssh_gssapi+in%3Atitle+-%3E+in%3Atitle))
  - 10.3p1@nixos-26.05
  - 10.3p1@nixos-unstable
- `opensshWithKerberos` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+opensshWithKerberos+in%3Atitle+-%3E+in%3Atitle))
  - 10.3p1@nixos-26.05
  - 10.3p1@nixos-unstable
- `openssh_hpnWithKerberos` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssh_hpnWithKerberos+in%3Atitle+-%3E+in%3Atitle))
  - 10.3p1@nixos-26.05
  - 10.3p1@nixos-unstable
Affected package maintainers: cc @numinit, @pyrox0, @philiptaron, @andir, @helsinki-Jo, @balsoft, @dasJ, @infinisil, @wahjava

## [CVE-2026-59995](https://nvd.nist.gov/vuln/detail/CVE-2026-59995)

**4.2 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:R/S:U/C:N/I:L/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): Low (L)

**sftp in OpenSSH before 10.4 does not properly constrain the …**
sftp in OpenSSH before 10.4 does not properly constrain the location of downloaded files when "sftp server:/path ." is used with an attacker-controlled server.

### References

- https://www.openwall.com/lists/oss-security/2026/07/06/5
- https://marc.info/?l=openssh-unix-dev&m=178333966933090&w=2
- https://www.openssh.org/releasenotes.html#10.4p1

### Affected packages

- `openssh` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssh+in%3Atitle+-%3E+in%3Atitle))
  - 10.3p1@nixos-26.05
  - 10.3p1@nixos-unstable
- `openssh_hpn` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssh_hpn+in%3Atitle+-%3E+in%3Atitle))
  - 10.3p1@nixos-26.05
  - 10.3p1@nixos-unstable
- `openssh_gssapi` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssh_gssapi+in%3Atitle+-%3E+in%3Atitle))
  - 10.3p1@nixos-26.05
  - 10.3p1@nixos-unstable
- `opensshWithKerberos` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+opensshWithKerberos+in%3Atitle+-%3E+in%3Atitle))
  - 10.3p1@nixos-26.05
  - 10.3p1@nixos-unstable
- `openssh_hpnWithKerberos` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssh_hpnWithKerberos+in%3Atitle+-%3E+in%3Atitle))
  - 10.3p1@nixos-26.05
  - 10.3p1@nixos-unstable
Affected package maintainers: cc @numinit, @pyrox0, @philiptaron, @andir, @helsinki-Jo, @balsoft, @dasJ, @infinisil, @wahjava

## [CVE-2026-59996](https://nvd.nist.gov/vuln/detail/CVE-2026-59996)

**4.2 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:R/S:U/C:N/I:L/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): Low (L)

**scp in OpenSSH before 10.4 may place a file in …**
scp in OpenSSH before 10.4 may place a file in the parent directory of an intended directory when the copy occurs between two remote destinations.

### References

- https://www.openwall.com/lists/oss-security/2026/07/06/5
- https://marc.info/?l=openssh-unix-dev&m=178333966933090&w=2
- https://www.openssh.org/releasenotes.html#10.4p1

### Affected packages

- `openssh` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssh+in%3Atitle+-%3E+in%3Atitle))
  - 10.3p1@nixos-26.05
  - 10.3p1@nixos-unstable
- `openssh_hpn` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssh_hpn+in%3Atitle+-%3E+in%3Atitle))
  - 10.3p1@nixos-26.05
  - 10.3p1@nixos-unstable
- `openssh_gssapi` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssh_gssapi+in%3Atitle+-%3E+in%3Atitle))
  - 10.3p1@nixos-26.05
  - 10.3p1@nixos-unstable
- `opensshWithKerberos` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+opensshWithKerberos+in%3Atitle+-%3E+in%3Atitle))
  - 10.3p1@nixos-26.05
  - 10.3p1@nixos-unstable
- `openssh_hpnWithKerberos` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssh_hpnWithKerberos+in%3Atitle+-%3E+in%3Atitle))
  - 10.3p1@nixos-26.05
  - 10.3p1@nixos-unstable
Affected package maintainers: cc @numinit, @pyrox0, @philiptaron, @andir, @helsinki-Jo, @balsoft, @dasJ, @infinisil, @wahjava

## [CVE-2026-60001](https://nvd.nist.gov/vuln/detail/CVE-2026-60001)

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:L/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): Low (L)

**sshd in OpenSSH before 10.4 does not always honor the …**
sshd in OpenSSH before 10.4 does not always honor the minimum authentication delay.

### References

- https://www.openwall.com/lists/oss-security/2026/07/06/5
- https://marc.info/?l=openssh-unix-dev&m=178333966933090&w=2
- https://www.openssh.org/releasenotes.html#10.4p1

### Affected packages

- `openssh` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssh+in%3Atitle+-%3E+in%3Atitle))
  - 10.3p1@nixos-26.05
  - 10.3p1@nixos-unstable
- `openssh_hpn` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssh_hpn+in%3Atitle+-%3E+in%3Atitle))
  - 10.3p1@nixos-26.05
  - 10.3p1@nixos-unstable
- `openssh_gssapi` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssh_gssapi+in%3Atitle+-%3E+in%3Atitle))
  - 10.3p1@nixos-26.05
  - 10.3p1@nixos-unstable
- `opensshWithKerberos` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+opensshWithKerberos+in%3Atitle+-%3E+in%3Atitle))
  - 10.3p1@nixos-26.05
  - 10.3p1@nixos-unstable
- `openssh_hpnWithKerberos` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssh_hpnWithKerberos+in%3Atitle+-%3E+in%3Atitle))
  - 10.3p1@nixos-26.05
  - 10.3p1@nixos-unstable
Affected package maintainers: cc @numinit, @pyrox0, @philiptaron, @andir, @helsinki-Jo, @balsoft, @dasJ, @infinisil, @wahjava

## [CVE-2026-60000](https://nvd.nist.gov/vuln/detail/CVE-2026-60000)

**3.7 LOW** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:N/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**sshd in OpenSSH before 10.4 allows remote attackers to cause …**
sshd in OpenSSH before 10.4 allows remote attackers to cause a denial of service (resource consumption from excessive authentication attempts) because MaxAuthTries was mishandled for GSSAPIAuthentication.

### References

- https://www.openwall.com/lists/oss-security/2026/07/06/5
- https://marc.info/?l=openssh-unix-dev&m=178333966933090&w=2
- https://www.openssh.org/releasenotes.html#10.4p1

### Affected packages

- `openssh` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssh+in%3Atitle+-%3E+in%3Atitle))
  - 10.3p1@nixos-26.05
  - 10.3p1@nixos-unstable
- `openssh_hpn` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssh_hpn+in%3Atitle+-%3E+in%3Atitle))
  - 10.3p1@nixos-26.05
  - 10.3p1@nixos-unstable
- `openssh_gssapi` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssh_gssapi+in%3Atitle+-%3E+in%3Atitle))
  - 10.3p1@nixos-26.05
  - 10.3p1@nixos-unstable
- `opensshWithKerberos` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+opensshWithKerberos+in%3Atitle+-%3E+in%3Atitle))
  - 10.3p1@nixos-26.05
  - 10.3p1@nixos-unstable
- `openssh_hpnWithKerberos` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssh_hpnWithKerberos+in%3Atitle+-%3E+in%3Atitle))
  - 10.3p1@nixos-26.05
  - 10.3p1@nixos-unstable
Affected package maintainers: cc @numinit, @pyrox0, @philiptaron, @andir, @helsinki-Jo, @balsoft, @dasJ, @infinisil, @wahjava

## [CVE-2026-59997](https://nvd.nist.gov/vuln/detail/CVE-2026-59997)

**4.2 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:R/S:U/C:L/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**internal-sftp in sshd in OpenSSH before 10.4 recognizes only the …**
internal-sftp in sshd in OpenSSH before 10.4 recognizes only the first 9 command-line arguments, which can be important if a later command-line argument would have helped to ensure the intended security properties of an SFTP connection.

### References

- https://www.openwall.com/lists/oss-security/2026/07/06/5
- https://marc.info/?l=openssh-unix-dev&m=178333966933090&w=2
- https://www.openssh.org/releasenotes.html#10.4p1

### Affected packages

- `openssh` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssh+in%3Atitle+-%3E+in%3Atitle))
  - 10.3p1@nixos-26.05
  - 10.3p1@nixos-unstable
- `openssh_hpn` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssh_hpn+in%3Atitle+-%3E+in%3Atitle))
  - 10.3p1@nixos-26.05
  - 10.3p1@nixos-unstable
- `openssh_gssapi` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssh_gssapi+in%3Atitle+-%3E+in%3Atitle))
  - 10.3p1@nixos-26.05
  - 10.3p1@nixos-unstable
- `opensshWithKerberos` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+opensshWithKerberos+in%3Atitle+-%3E+in%3Atitle))
  - 10.3p1@nixos-26.05
  - 10.3p1@nixos-unstable
- `openssh_hpnWithKerberos` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssh_hpnWithKerberos+in%3Atitle+-%3E+in%3Atitle))
  - 10.3p1@nixos-26.05
  - 10.3p1@nixos-unstable
Affected package maintainers: cc @numinit, @pyrox0, @philiptaron, @andir, @helsinki-Jo, @balsoft, @dasJ, @infinisil, @wahjava

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/539863
