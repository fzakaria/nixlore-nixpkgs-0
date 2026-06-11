From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Weblate: security issues < 2026.6
Date: Thu, 11 Jun 2026 09:13:16 +0000
Message-ID: <530654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530654
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1902)

## [CVE-2026-50127](https://nvd.nist.gov/vuln/detail/CVE-2026-50127)

**5.9 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:H/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Weblate SSRF: outbound URL guard misses the NAT64 well-known prefix (64:ff9b::/96)**
Weblate is a web based localization tool. From version 5.15 to before version 2026.6, Weblate's VCS_RESTRICT_PRIVATE did not properly account for some transitional IPv6 ranges, multicast addresses, or some semi-private IPv4 ranges, which allowed some addresses to bypass private range restrictions. This issue has been patched in version 2026.6.

### References

- [https://github.com/WeblateOrg/weblate/security/advisories/GHSA-vmfc-9982-2m45](https://github.com/WeblateOrg/weblate/security/advisories/GHSA-vmfc-9982-2m45) (`x_refsource_CONFIRM`)
- [https://github.com/WeblateOrg/weblate/pull/19768](https://github.com/WeblateOrg/weblate/pull/19768) (`x_refsource_MISC`)
- [https://github.com/WeblateOrg/weblate/releases/tag/weblate-2026.6](https://github.com/WeblateOrg/weblate/releases/tag/weblate-2026.6) (`x_refsource_MISC`)

### Affected packages

- `weblate` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+weblate+in%3Atitle+-%3E+in%3Atitle))
  - 5.17@nixos-26.05
  - 5.17@nixos-unstable
Affected package maintainers: cc @erictapen

## [CVE-2026-45106](https://nvd.nist.gov/vuln/detail/CVE-2026-45106)

**4.6 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:R/S:U/C:L/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Weblate: Stored HTML injection in editor search preview**
Weblate is a web based localization tool. Prior to version 2026.5, Weblate's live search preview renders unit source and context as HTML without escaping. Any contributor whose content reaches those fields stores HTML and CSS that runs inside the authenticated editor of every user who runs a matching search. This issue has been patched in version 2026.5.

### References

- [https://github.com/WeblateOrg/weblate/security/advisories/GHSA-6wxc-8mgq-w26m](https://github.com/WeblateOrg/weblate/security/advisories/GHSA-6wxc-8mgq-w26m) (`x_refsource_CONFIRM`)
- [https://github.com/WeblateOrg/weblate/pull/19422](https://github.com/WeblateOrg/weblate/pull/19422) (`x_refsource_MISC`)
- [https://github.com/WeblateOrg/weblate/releases/tag/weblate-2026.5](https://github.com/WeblateOrg/weblate/releases/tag/weblate-2026.5) (`x_refsource_MISC`)

### Affected packages

- `weblate` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+weblate+in%3Atitle+-%3E+in%3Atitle))
  - 5.17@nixos-26.05
  - 5.17@nixos-unstable
Affected package maintainers: cc @erictapen

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/530654
