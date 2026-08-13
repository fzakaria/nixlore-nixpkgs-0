From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openssh: security issues < 10.5
Date: Thu, 13 Aug 2026 08:05:37 +0000
Message-ID: <552175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/552175
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org//issues/NIXPKGS-2026-2409)

## [CVE-2026-73283](https://nvd.nist.gov/vuln/detail/CVE-2026-73283)

**2.5 LOW** | CVSS:3.1/AV:L/AC:H/PR:L/UI:N/S:U/C:N/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**In sshd in OpenSSH before 10.5, the restrict keyword (in …**
In sshd in OpenSSH before 10.5, the restrict keyword (in authorized_keys) was supposed to be applicable to tunnel forwarding but was not.

### References

- https://www.openssh.org/releasenotes.html#10.5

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
Affected package maintainers: cc @pyrox0, @andir, @dasJ, @helsinki-Jo, @philiptaron, @leona-ya, @numinit, @balsoft, @wahjava

## [CVE-2026-73282](https://nvd.nist.gov/vuln/detail/CVE-2026-73282)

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

**In ssh in OpenSSH before 10.5, a use-after-free for realloc …**
In ssh in OpenSSH before 10.5, a use-after-free for realloc data can occur if a certain pair of remote-forwarding operations are concurrent.

### References

- https://www.openssh.org/releasenotes.html#10.5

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
Affected package maintainers: cc @pyrox0, @andir, @dasJ, @helsinki-Jo, @philiptaron, @leona-ya, @numinit, @balsoft, @wahjava

## [CVE-2026-73281](https://nvd.nist.gov/vuln/detail/CVE-2026-73281)

**3.5 LOW** | CVSS:3.1/AV:N/AC:H/PR:L/UI:N/S:C/C:N/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**In ssh-agent in OpenSSH before 10.5, some operations can occur …**
In ssh-agent in OpenSSH before 10.5, some operations can occur remotely but were intended to occur only locally, including operations that add tokens or use keys. This is caused by misinteraction between agent locking and the session-bind@openssh.com extension.

### References

- https://www.openssh.org/releasenotes.html#10.5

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
Affected package maintainers: cc @pyrox0, @andir, @dasJ, @helsinki-Jo, @philiptaron, @leona-ya, @numinit, @balsoft, @wahjava

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/552175
