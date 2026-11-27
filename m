From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kestra: Content-Disposition filename parameter injection through unvalidated `namespace` path segment in namespace-files export endpoint
Date: Fri, 27 Nov 2026 13:46:01 +0000
Message-ID: <594103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/594103
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3640)

## [CVE-2026-122263](https://tracker.security.nixos.org/suggestions/by-id/79616) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-122263))

**2.6 LOW** | CVSS:3.1/AV:N/AC:H/PR:L/UI:R/S:U/C:N/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Kestra: Content-Disposition filename parameter injection through unvalidated `namespace` path segment in namespace-files export endpoint**
Kestra is an open-source control plane for workflows across data, infrastructure, and applications. Prior to version 2.0.1, the namespace-files export endpoint places an unvalidated namespace path segment into the Content-Disposition filename of the ZIP download. An attacker who tricks a user into following a crafted export URL can inject Content-Disposition header parameters to spoof the saved filename or extension. This issue is fixed in version 2.0.1.

### References

- [https://github.com/kestra-io/kestra/security/advisories/GHSA-9gp7-896w-m3r7](https://github.com/kestra-io/kestra/security/advisories/GHSA-9gp7-896w-m3r7) (`x_refsource_CONFIRM`)
- [https://github.com/kestra-io/kestra/commit/1be8ce08f8e86ec7bd4cf79b28a61be033b3b875](https://github.com/kestra-io/kestra/commit/1be8ce08f8e86ec7bd4cf79b28a61be033b3b875) (`x_refsource_MISC`)
- [https://github.com/kestra-io/kestra/releases/tag/v2.0.1](https://github.com/kestra-io/kestra/releases/tag/v2.0.1) (`x_refsource_MISC`)

## Affected packages

- `python313Packages.kestra` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.kestra+in%3Atitle))
  - 2.0.0@master
  - 1.3.0@release-26.05
  - 2.0.0@release-26.11
- `python314Packages.kestra` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.kestra+in%3Atitle))
  - 2.0.0@master
  - 1.3.0@release-26.05
  - 2.0.0@release-26.11

## Affected package maintainers

@DataHearth

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/594103
