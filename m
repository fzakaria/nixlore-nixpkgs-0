From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Jenkins: security issues < 2.555.3
Date: Thu, 11 Jun 2026 09:09:31 +0000
Message-ID: <530651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530651
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1901)

## [CVE-2026-53441](https://nvd.nist.gov/vuln/detail/CVE-2026-53441)

**Jenkins 2.483 through 2.567 (both inclusive), LTS 2.492.1 through 2.555.2 …**
Jenkins 2.483 through 2.567 (both inclusive), LTS 2.492.1 through 2.555.2 (both inclusive) does not escape the user-provided description of a generic offline cause that could be set through the `POST config.xml` API, resulting in a stored cross-site scripting (XSS) vulnerability exploitable by attackers with Agent/Configure permission.

### References

- [Jenkins Security Advisory 2026-06-10](https://www.jenkins.io/security/advisory/2026-06-10/#SECURITY-3731) (`vendor-advisory`)

### Affected packages

- `jenkins` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+jenkins+in%3Atitle+-%3E+in%3Atitle))
  - 2.555.2@nixos-26.05
  - 2.555.2@nixos-unstable
Affected package maintainers: cc @earldouglas, @felixsinger

## [CVE-2026-53438](https://nvd.nist.gov/vuln/detail/CVE-2026-53438)

**4.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:N/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**A missing permission check in Jenkins 2.567 and earlier, LTS …**
A missing permission check in Jenkins 2.567 and earlier, LTS 2.555.2 and earlier allows attackers with Item/Cancel permission, but lacking Item/Read permission, to cancel queue items they do not have permission to view.

### References

- [Jenkins Security Advisory 2026-06-10](https://www.jenkins.io/security/advisory/2026-06-10/#SECURITY-3712) (`vendor-advisory`)

### Affected packages

- `jenkins` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+jenkins+in%3Atitle+-%3E+in%3Atitle))
  - 2.555.2@nixos-26.05
  - 2.555.2@nixos-unstable
Affected package maintainers: cc @earldouglas, @felixsinger

## [CVE-2026-53439](https://nvd.nist.gov/vuln/detail/CVE-2026-53439)

**4.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Missing permission checks in Jenkins 2.567 and earlier, LTS 2.555.2 …**
Missing permission checks in Jenkins 2.567 and earlier, LTS 2.555.2 and earlier allow attackers with Overall/Read permission to determine other users' configured timezone and to enumerate view names of other users' "My Views".

### References

- [Jenkins Security Advisory 2026-06-10](https://www.jenkins.io/security/advisory/2026-06-10/#SECURITY-3713) (`vendor-advisory`)

### Affected packages

- `jenkins` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+jenkins+in%3Atitle+-%3E+in%3Atitle))
  - 2.555.2@nixos-26.05
  - 2.555.2@nixos-unstable
Affected package maintainers: cc @earldouglas, @felixsinger

## [CVE-2026-53436](https://nvd.nist.gov/vuln/detail/CVE-2026-53436)

**4.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:U/C:N/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Jenkins 2.567 and earlier, LTS 2.555.2 and earlier improperly determines …**
Jenkins 2.567 and earlier, LTS 2.555.2 and earlier improperly determines that a redirect URL after login is legitimately pointing to Jenkins when it contains relative path segments (`./` or `../`), allowing attackers to perform phishing attacks.

### References

- [Jenkins Security Advisory 2026-06-10](https://www.jenkins.io/security/advisory/2026-06-10/#SECURITY-3711+3755) (`vendor-advisory`)

### Affected packages

- `jenkins` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+jenkins+in%3Atitle+-%3E+in%3Atitle))
  - 2.555.2@nixos-26.05
  - 2.555.2@nixos-unstable
Affected package maintainers: cc @earldouglas, @felixsinger

## [CVE-2026-53440](https://nvd.nist.gov/vuln/detail/CVE-2026-53440)

**4.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:U/C:N/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Jenkins 2.567 and earlier, LTS 2.555.2 and earlier does not …**
Jenkins 2.567 and earlier, LTS 2.555.2 and earlier does not ensure that the "from" parameter in the "Delegate to servlet container" security realm is safe to redirect to after login, allowing attackers to perform phishing attacks by redirecting users to an attacker-controlled domain.

### References

- [Jenkins Security Advisory 2026-06-10](https://www.jenkins.io/security/advisory/2026-06-10/#SECURITY-3721) (`vendor-advisory`)

### Affected packages

- `jenkins` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+jenkins+in%3Atitle+-%3E+in%3Atitle))
  - 2.555.2@nixos-26.05
  - 2.555.2@nixos-unstable
Affected package maintainers: cc @earldouglas, @felixsinger

## [CVE-2026-53437](https://nvd.nist.gov/vuln/detail/CVE-2026-53437)

**4.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:U/C:N/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Jenkins 2.567 and earlier, LTS 2.555.2 and earlier improperly determines …**
Jenkins 2.567 and earlier, LTS 2.555.2 and earlier improperly determines that a redirect URL after login is legitimately pointing to Jenkins when it contains tab or newline characters between `//`, allowing attackers to perform phishing attacks.

### References

- [Jenkins Security Advisory 2026-06-10](https://www.jenkins.io/security/advisory/2026-06-10/#SECURITY-3711+3755) (`vendor-advisory`)

### Affected packages

- `jenkins` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+jenkins+in%3Atitle+-%3E+in%3Atitle))
  - 2.555.2@nixos-26.05
  - 2.555.2@nixos-unstable
Affected package maintainers: cc @earldouglas, @felixsinger

## [CVE-2026-53435](https://nvd.nist.gov/vuln/detail/CVE-2026-53435)

**8.8 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**In Jenkins 2.567 and earlier, LTS 2.555.2 and earlier, it …**
In Jenkins 2.567 and earlier, LTS 2.555.2 and earlier, it is possible for attackers to have Jenkins deserialize arbitrary types defined in Jenkins core or plugins from an attacker-controlled `config.xml` submission in a way that allows them to handle HTTP requests afterwards.
This can be used to impersonate any user and send HTTP requests on their behalf, up to and including use of the Script Console to run arbitrary code, or to read arbitrary files from the Jenkins controller.

### References

- [Jenkins Security Advisory 2026-06-10](https://www.jenkins.io/security/advisory/2026-06-10/#SECURITY-3707) (`vendor-advisory`)

### Affected packages

- `jenkins` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+jenkins+in%3Atitle+-%3E+in%3Atitle))
  - 2.555.2@nixos-26.05
  - 2.555.2@nixos-unstable
Affected package maintainers: cc @earldouglas, @felixsinger

## [CVE-2026-53442](https://nvd.nist.gov/vuln/detail/CVE-2026-53442)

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

**Jenkins 2.567 and earlier, LTS 2.555.2 and earlier does not …**
Jenkins 2.567 and earlier, LTS 2.555.2 and earlier does not encrypt secrets from POST config.xml submissions before storing them in job configurations unencrypted in job config.xml files on the Jenkins controller where they can be viewed by users with Item/Extended Read permission, or access to the Jenkins controller file system.

### References

- [Jenkins Security Advisory 2026-06-10](https://www.jenkins.io/security/advisory/2026-06-10/#SECURITY-3744) (`vendor-advisory`)

### Affected packages

- `jenkins` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+jenkins+in%3Atitle+-%3E+in%3Atitle))
  - 2.555.2@nixos-26.05
  - 2.555.2@nixos-unstable
Affected package maintainers: cc @earldouglas, @felixsinger

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/530651
