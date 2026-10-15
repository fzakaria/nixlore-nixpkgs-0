From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Potential command execution on the host running JFrog CLI.
Date: Thu, 15 Oct 2026 07:01:53 +0000
Message-ID: <574303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574303
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3034)

## [CVE-2026-92892](https://tracker.security.nixos.org/suggestions/by-id/53993) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-92892))

**9.0 CRITICAL** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:C/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Potential command execution on the host running JFrog CLI.**
Potential arbitrary code execution, under specific configurations.

### References

- https://docs.jfrog.com/releases/docs/jfrog-security-advisories (`vendor-advisory`)
- https://github.com/jfrog/jfrog-cli/releases (`vendor-advisory`)

## Affected packages

- `jfrog-cli` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+jfrog-cli+in%3Atitle+-%3E+in%3Atitle))
  - 2.124.0@master
  - 2.78.10@release-25.11
  - 2.103.0@release-26.05

## Affected package maintainers

@Detegr

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/574303
