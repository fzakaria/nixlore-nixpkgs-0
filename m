From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wails before 2.17.1 on Linux Origin Validation Error via IPC Bridge
Date: Fri, 27 Nov 2026 13:56:37 +0000
Message-ID: <594141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/594141
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3678)

## [CVE-2026-136628](https://tracker.security.nixos.org/suggestions/by-id/79286) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-136628))

**7.6 HIGH** | CVSS:4.0/AV:N/AC:H/AT:P/PR:N/UI:P/VC:H/VI:H/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
- Modified Vulnerable System Impact Availability (MVA): Low (L)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
- Modified Subsequent System Impact Integrity (MSI): Negligible (N)
- Modified Subsequent System Impact Availability (MSA): Negligible (N)
- Safety (S): Not Defined (X)
- Automatable (AU): Not Defined (X)
- Recovery (R): Not Defined (X)
- Value Density (V): Not Defined (X)
- Vulnerability Response Effort (RE): Not Defined (X)
- Provider Urgency (U): Not Defined (X)
- Confidentiality Req. (CR): Not Defined (X)
- Integrity Req. (IR): Not Defined (X)
- Availability Req. (AR): Not Defined (X)
- Exploit Maturity (E): Not Defined (X)

**Wails before 2.17.1 on Linux Origin Validation Error via IPC Bridge**
Wails before 2.17.1 on Linux contains an origin validation error in the sendMessageToBackend WebKitGTK handler that allows child-frame scripts to invoke the privileged IPC channel. Attackers controlling content loaded in an iframe can post messages that pass the top-level URI origin check and call bound Go methods and Wails runtime operations.

### References

- [GitHub Security Advisory (GHSA-r5j2-ghh9-2jqw)](https://github.com/wailsapp/wails/security/advisories/GHSA-r5j2-ghh9-2jqw) (`vendor-advisory`)
- https://github.com/wailsapp/wails/commit/99fd52407fc2be283e3572920749975dff98c14c (`patch`)
- https://github.com/wailsapp/wails/commit/0d660b45a2e2ad82ecc3947d30806505c1837fde (`patch`)
- [wails v2.17.1 Release Notes](https://github.com/wailsapp/wails/releases/tag/v2.17.1) (`release-notes`)
- https://github.com/wailsapp/wails/blob/v2.17.0/v2/internal/frontend/desktop/linux/window.c#L50-L75 (`technical-description`)
- [VulnCheck Advisory: Wails before 2.17.1 on Linux Origin Validation Error via IPC Bridge](https://www.vulncheck.com/advisories/wails-before-2.17.1-on-linux-origin-validation-error-via-ipc-bridge) (`third-party-advisory`)

## Affected packages

- `wails` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wails+in%3Atitle))
  - 2.17.0@master
  - 2.12.0@release-26.05
  - 2.17.0@release-26.11

## Affected package maintainers

@thtrf

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/594141
