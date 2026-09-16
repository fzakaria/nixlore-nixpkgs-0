From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Singularity: Incorrect path matching for 'limit container paths' directive
Date: Wed, 16 Sep 2026 11:42:07 +0000
Message-ID: <563861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563861
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org//issues/NIXPKGS-2026-2602)

## [CVE-2026-47215](https://nvd.nist.gov/vuln/detail/CVE-2026-47215)

**4.8 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:L/UI:R/S:U/C:L/I:L/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): Low (L)

**Singularity: Incorrect path matching for 'limit container paths' directive**
SingularityCE and SingularityPRO are open source container platforms. Prior to SingularityCE 4.4.2 and SingularityPRO 4.3.9 and 4.1.14, incorrect path-string matching in the singularity.conf limit container paths directive allows a container in a sibling directory such as /data/safe-but-unsafe to be run when /data/safe is allowed under setuid mode. This permits a user to run a container from outside the administrator's configured path allowlist. Installations that do not use limit container paths are not affected. This issue is fixed in SingularityCE 4.4.2 and SingularityPRO 4.3.9 and 4.1.14.

### References

- [https://github.com/sylabs/singularity/security/advisories/GHSA-wqcr-7rf3-f64m](https://github.com/sylabs/singularity/security/advisories/GHSA-wqcr-7rf3-f64m) (`x_refsource_CONFIRM`)
- [https://github.com/sylabs/singularity/pull/4152](https://github.com/sylabs/singularity/pull/4152) (`x_refsource_MISC`)
- [https://github.com/sylabs/singularity/commit/c08791793e843d4c9c1f2fc1d9d12abef747378f](https://github.com/sylabs/singularity/commit/c08791793e843d4c9c1f2fc1d9d12abef747378f) (`x_refsource_MISC`)
- [https://github.com/sylabs/singularity/commit/c1dc9470a769e6e534b588a4ed521768ca4fc0d1](https://github.com/sylabs/singularity/commit/c1dc9470a769e6e534b588a4ed521768ca4fc0d1) (`x_refsource_MISC`)
- [https://github.com/sylabs/singularity/releases/tag/v4.4.2](https://github.com/sylabs/singularity/releases/tag/v4.4.2) (`x_refsource_MISC`)

### Affected packages

- `singularity` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+singularity+in%3Atitle+-%3E+in%3Atitle))
  - 4.4.1@nixos-26.05
  - 4.4.1@nixos-unstable
- `singularity-overriden-nixos` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+singularity-overriden-nixos+in%3Atitle+-%3E+in%3Atitle))
  - 4.4.1@nixos-26.05
  - 4.4.1@nixos-unstable
Affected package maintainers: cc @jbedo, @ShamrockLee

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/563861
