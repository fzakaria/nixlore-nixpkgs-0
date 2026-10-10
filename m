From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Eog: eog: arbitrary code execution via heap buffer overflow in png metadata reader
Date: Sat, 10 Oct 2026 08:25:08 +0000
Message-ID: <572413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/572413
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2962)

## [CVE-2026-107651](https://tracker.security.nixos.org/suggestions/by-id/50296) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-107651))

**5.5 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Eog: eog: arbitrary code execution via heap buffer overflow in png metadata reader**
A flaw was found in Eye of GNOME (eog). A heap-based buffer overflow exists in the PNG metadata reader due to improper state handling when parsing split metadata chunks. A remote attacker could exploit this flaw by enticing a user into opening a specially crafted PNG file, potentially leading to arbitrary code execution or a Denial of Service (DoS) via application crash.

### References

- https://access.redhat.com/security/cve/CVE-2026-107651 (`x_refsource_REDHAT`, `vdb-entry`)
- [RHBZ#2547986](https://bugzilla.redhat.com/show_bug.cgi?id=2547986) (`issue-tracking`, `x_refsource_REDHAT`)

### Additional comment
```
Upstream issue: https://gitlab.gnome.org/GNOME/eog/-/issues/342
```
## Affected packages

- `eog` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+eog+in%3Atitle+-%3E+in%3Atitle))
  - 50.2@master
  - 49.1@release-25.11
  - 50.1@release-26.05

## Affected package maintainers

@theCapypara, @jtojnar, @bobby285271, @thunze, @nekowinston

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/572413
