From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: JetBrains IDEs: security issues < 2026.2
Date: Fri, 24 Jul 2026 18:09:10 +0000
Message-ID: <545332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545332
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2269)

## [CVE-2026-64800](https://nvd.nist.gov/vuln/detail/CVE-2026-64800)

**3.5 LOW** | CVSS:3.1/AV:N/AC:L/PR:L/UI:R/S:U/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**In JetBrains GoLand before 2026.2 sensitive configuration values written to …**
In JetBrains GoLand before 2026.2 sensitive configuration values written to log files by default

### References

- https://www.jetbrains.com/privacy-security/issues-fixed/

### Affected packages

- `jetbrains.goland` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+jetbrains.goland+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.2@nixos-26.05
  - 2026.1.2@nixos-unstable
Affected package maintainers: cc @leona-ya, @tymscar, @theCapypara, @jamesward

## [CVE-2026-64807](https://nvd.nist.gov/vuln/detail/CVE-2026-64807)

**7.8 HIGH** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**In JetBrains WebStorm before 2026.2 arbitrary code execution was possible …**
In JetBrains WebStorm before 2026.2 arbitrary code execution was possible via a project-supplied linter configuration

### References

- https://www.jetbrains.com/privacy-security/issues-fixed/

### Affected packages

- `jetbrains.webstorm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+jetbrains.webstorm+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.3@nixos-26.05
  - 2026.1.3@nixos-unstable
Affected package maintainers: cc @baldo, @theCapypara, @leona-ya, @tymscar, @jamesward

## [CVE-2026-65908](https://nvd.nist.gov/vuln/detail/CVE-2026-65908)

**8.6 HIGH** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:C/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**In JetBrains PyCharm before 2026.1.4, 2026.2 arbitrary code execution via …**
In JetBrains PyCharm before 2026.1.4, 2026.2 arbitrary code execution via malicious Python executable was possible on untrusted project open

### References

- https://www.jetbrains.com/privacy-security/issues-fixed/

### Affected packages

- `jetbrains.pycharm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+jetbrains.pycharm+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.2@nixos-26.05
  - 2026.1.2@nixos-unstable
- `jetbrains.pycharm-oss` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+jetbrains.pycharm-oss+in%3Atitle+-%3E+in%3Atitle))
  - 2025.3.3@nixos-26.05
  - 2025.3.3@nixos-unstable
Affected package maintainers: cc @theCapypara, @leona-ya, @tymscar, @jamesward

## [CVE-2026-64805](https://nvd.nist.gov/vuln/detail/CVE-2026-64805)

**8.4 HIGH** | CVSS:3.1/AV:L/AC:L/PR:N/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**In JetBrains WebStorm before 2026.2 arbitrary code execution was possible …**
In JetBrains WebStorm before 2026.2 arbitrary code execution was possible before granting project trust via project-local package-manager tooling

### References

- https://www.jetbrains.com/privacy-security/issues-fixed/

### Affected packages

- `jetbrains.webstorm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+jetbrains.webstorm+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.3@nixos-26.05
  - 2026.1.3@nixos-unstable
Affected package maintainers: cc @baldo, @theCapypara, @leona-ya, @tymscar, @jamesward

## [CVE-2026-64802](https://nvd.nist.gov/vuln/detail/CVE-2026-64802)

**7.8 HIGH** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**In JetBrains GoLand before 2026.2 arbitrary code execution was possible …**
In JetBrains GoLand before 2026.2 arbitrary code execution was possible before granting project trust in the Go Modules integration

### References

- https://www.jetbrains.com/privacy-security/issues-fixed/

### Affected packages

- `jetbrains.goland` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+jetbrains.goland+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.2@nixos-26.05
  - 2026.1.2@nixos-unstable
Affected package maintainers: cc @leona-ya, @tymscar, @theCapypara, @jamesward

## [CVE-2026-64808](https://nvd.nist.gov/vuln/detail/CVE-2026-64808)

**8.4 HIGH** | CVSS:3.1/AV:L/AC:L/PR:N/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**In JetBrains PhpStorm before 2026.2 arbitrary code execution was possible …**
In JetBrains PhpStorm before 2026.2 arbitrary code execution was possible before granting project trust via project tooling

### References

- https://www.jetbrains.com/privacy-security/issues-fixed/

### Affected packages

- `jetbrains.phpstorm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+jetbrains.phpstorm+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.3@nixos-26.05
  - 2026.1.3@nixos-unstable
Affected package maintainers: cc @jamesward, @tymscar, @leona-ya, @theCapypara

## [CVE-2026-64809](https://nvd.nist.gov/vuln/detail/CVE-2026-64809)

**8.4 HIGH** | CVSS:3.1/AV:L/AC:L/PR:N/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**In JetBrains PhpStorm before 2026.2 arbitrary code execution was possible …**
In JetBrains PhpStorm before 2026.2 arbitrary code execution was possible before granting project trust via the configured interpreter

### References

- https://www.jetbrains.com/privacy-security/issues-fixed/

### Affected packages

- `jetbrains.phpstorm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+jetbrains.phpstorm+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.3@nixos-26.05
  - 2026.1.3@nixos-unstable
Affected package maintainers: cc @jamesward, @tymscar, @leona-ya, @theCapypara

## [CVE-2026-64806](https://nvd.nist.gov/vuln/detail/CVE-2026-64806)

**8.4 HIGH** | CVSS:3.1/AV:L/AC:L/PR:N/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**In JetBrains WebStorm before 2026.2 arbitrary code execution was possible …**
In JetBrains WebStorm before 2026.2 arbitrary code execution was possible before granting project trust via the configured Node.js interpreter

### References

- https://www.jetbrains.com/privacy-security/issues-fixed/

### Affected packages

- `jetbrains.webstorm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+jetbrains.webstorm+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.3@nixos-26.05
  - 2026.1.3@nixos-unstable
Affected package maintainers: cc @baldo, @theCapypara, @leona-ya, @tymscar, @jamesward

## [CVE-2026-64803](https://nvd.nist.gov/vuln/detail/CVE-2026-64803)

**7.8 HIGH** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**In JetBrains GoLand before 2026.2 arbitrary code execution was possible …**
In JetBrains GoLand before 2026.2 arbitrary code execution was possible before granting project trust via the configured Go SDK

### References

- https://www.jetbrains.com/privacy-security/issues-fixed/

### Affected packages

- `jetbrains.goland` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+jetbrains.goland+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.2@nixos-26.05
  - 2026.1.2@nixos-unstable
Affected package maintainers: cc @leona-ya, @tymscar, @theCapypara, @jamesward

## [CVE-2026-64804](https://nvd.nist.gov/vuln/detail/CVE-2026-64804)

**8.4 HIGH** | CVSS:3.1/AV:L/AC:L/PR:N/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**In JetBrains WebStorm before 2026.2 arbitrary code execution was possible …**
In JetBrains WebStorm before 2026.2 arbitrary code execution was possible before granting project trust via project-local linter tooling

### References

- https://www.jetbrains.com/privacy-security/issues-fixed/

### Affected packages

- `jetbrains.webstorm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+jetbrains.webstorm+in%3Atitle+-%3E+in%3Atitle))
  - 2026.1.3@nixos-26.05
  - 2026.1.3@nixos-unstable
Affected package maintainers: cc @baldo, @theCapypara, @leona-ya, @tymscar, @jamesward

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/545332
