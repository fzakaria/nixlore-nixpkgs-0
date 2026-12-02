From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Filebeat Uncontrolled Resource Consumption
Date: Wed, 02 Dec 2026 14:30:44 +0000
Message-ID: <596632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596632
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3769)

## [CVE-2026-139907](https://tracker.security.nixos.org/suggestions/by-id/82544) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-139907))

**7.5 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Filebeat Uncontrolled Resource Consumption**
An uncontrolled resource consumption vulnerability was identified in the Filebeat http_endpoint input component. When HMAC validation is configured and the maximum body size is not explicitly restricted, a user-supplied input is processed without size limitations. A specially crafted payload can cause the product to exhaust available memory, resulting in a denial of service.

### References

- https://discuss.elastic.co/t/392149 (`vendor-advisory`)

## Affected packages

- `filebeat` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+filebeat+in%3Atitle))
  - 7.17.27@master
  - 7.17.27@release-26.05
  - 7.17.27@release-26.11
- `filebeat7` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+filebeat7+in%3Atitle))
  - 7.17.27@master
  - 7.17.27@release-26.05
  - 7.17.27@release-26.11
- `filebeat8` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+filebeat8+in%3Atitle))
  - 8.19.26@master
  - 8.19.17@release-26.05
  - 8.19.24@release-26.11

## Affected package maintainers

@srhb, @basvandijk, @dfithian

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/596632
