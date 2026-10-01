From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cri-o: cri-o: sandbox state poisoning via pod annotations may expose runtime socket
Date: Thu, 01 Oct 2026 15:54:18 +0000
Message-ID: <569064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569064
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2855)

## [CVE-2026-62146](https://tracker.security.nixos.org/suggestions/by-id/46552) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-62146))

**7.8 HIGH** | CVSS:3.1/AV:L/AC:H/PR:L/UI:N/S:C/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Cri-o: cri-o: sandbox state poisoning via pod annotations may expose runtime socket**
A trust-boundary flaw in CRI-O's sandbox state persistence allows attacker-influenced pod metadata to overwrite CRI-O's own reserved sandbox bookkeeping; once reloaded as trusted after a restart, a later container recreate in that sandbox can expose a host-side runtime-management resource inside the container, enabling container escape.

### References

- https://access.redhat.com/security/cve/CVE-2026-62146 (`x_refsource_REDHAT`, `vdb-entry`)
- [RHBZ#2499618](https://bugzilla.redhat.com/show_bug.cgi?id=2499618) (`x_refsource_REDHAT`, `issue-tracking`)
- https://github.com/cri-o/cri-o/security/advisories/GHSA-6wmc-5877-hgc9

## Affected packages

- `cri-o` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+cri-o+in%3Atitle+-%3E+in%3Atitle))
- `cri-o-unwrapped` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+cri-o-unwrapped+in%3Atitle+-%3E+in%3Atitle))

## Affected package maintainers

@vdemeester, @saschagrunert

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/569064
