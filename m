From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: teamviewer: security issues < 15.84.7
Date: Tue, 08 Dec 2026 13:55:49 +0000
Message-ID: <599260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599260
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3786)

## [CVE-2026-111586](https://tracker.security.nixos.org/suggestions/by-id/84797) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-111586))

**7.5 HIGH** | CVSS:3.1/AV:N/AC:H/PR:N/UI:R/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Symlink-Based Path Traversal in TeamViewer File Transfer Allows Arbitrary File Write**
Improper limitation of a pathname to a restricted directory in the remote file transfer functionality of TeamViewer Full Client and TeamViewer Host for Linux prior to version 15.84 allows a malicious remote session participant to write attacker-controlled files outside the user-selected destination directory. Exploitation requires the victim to connect to an attacker-controlled TeamViewer client. Insufficient validation of symbolic link targets and intermediate path components causes subsequent file writes to follow the received link. Successful exploitation may lead to arbitrary code execution with the privileges of the affected user. The vulnerability does not itself grant elevated privileges.

### References

- https://www.teamviewer.com/en/resources/trust-center/security-bulletins/tv-2026-1015/ (`vendor-advisory`)

## [CVE-2026-125690](https://tracker.security.nixos.org/suggestions/by-id/86692) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-125690))

**10.0 CRITICAL** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:C/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Critical RCE Vulnerability in Teamviewer Clients**
A chain of vulnerabilities in TeamViewer Remote,
Tensor and ONE clients could allow an unauthenticated attacker to achieve
remote code execution (RCE). Fixed versions are available for all affected
products and platforms. Users are strongly advised to update immediately.
Further technical details are withheld temporarily to reduce the risk of
exploitation.

### References

- https://www.teamviewer.com/en/resources/trust-center/security-bulletins/tv-2026-1017/ (`vendor-advisory`)

## [CVE-2026-125689](https://tracker.security.nixos.org/suggestions/by-id/84895) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-125689))

**8.8 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Out-of-bounds write in TeamViewer Full Client**
An out-of-bounds write vulnerability in TeamViewer Full Client prior to version 15.84 has been identified in the viewer-side frame decoding functionality. A remote attacker may exploit improper validation of attacker-controlled data to write beyond the bounds of an allocated memory buffer. Successful exploitation could result in a crash, memory corruption, or potentially arbitrary code execution. User interaction is required to establish a remote session.

### References

- https://www.teamviewer.com/en/resources/trust-center/security-bulletins/tv-2026-1015/ (`vendor-advisory`)

## Affected packages

- `teamviewer` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+teamviewer+in%3Atitle))
  - 15.82.6@master
  - 15.74.3@release-26.05
  - 15.82.6@release-26.11

## Affected package maintainers

@gador, @jraygauthier, @c4patino

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599260
