From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Snipe-IT: Bulk editing users allowed `ldap_import` and `activated_in` bulk editing users
Date: Tue, 09 Jun 2026 08:09:20 +0000
Message-ID: <529813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529813
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1886)

## [CVE-2026-48507](https://nvd.nist.gov/vuln/detail/CVE-2026-48507)

**7.1 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:N/I:L/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): High (H)

**Snipe-IT: Bulk editing users allowed `ldap_import` and `activated_in` bulk editing users**
Snipe-IT is an IT asset/license management system. A vulnerability in versions prior to 8.6.0 allows a non-admin user holding only the granular `users.edit` permission to lock every admin out of the instance  by editing the `activated` flag (which determines whether or not a user can login) and the `ldap_import` flag, which determines whether or not the user can request a password reset. Version 8.6.0 contains a patch.

### References

- [https://github.com/grokability/snipe-it/security/advisories/GHSA-6f75-x745-xcpr](https://github.com/grokability/snipe-it/security/advisories/GHSA-6f75-x745-xcpr) (`x_refsource_CONFIRM`)
- [https://github.com/grokability/snipe-it/commit/403f9c848b05274642f64450696bdcdc242a352a](https://github.com/grokability/snipe-it/commit/403f9c848b05274642f64450696bdcdc242a352a) (`x_refsource_MISC`)

### Affected packages

- `snipe-it` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+snipe-it+in%3Atitle+-%3E+in%3Atitle))
  - 8.4.1@nixos-26.05
  - 8.4.1@nixos-unstable
Affected package maintainers: cc @yayayayaka

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/529813
