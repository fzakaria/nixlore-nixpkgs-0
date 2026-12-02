From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Packetbeat MySQL protocol parser out-of-bounds read
Date: Wed, 02 Dec 2026 14:30:35 +0000
Message-ID: <596631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596631
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3768)

## [CVE-2026-141219](https://tracker.security.nixos.org/suggestions/by-id/82570) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-141219))

**6.5 MEDIUM** | CVSS:3.1/AV:A/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Adjacent (A)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Adjacent (A)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Packetbeat MySQL protocol parser out-of-bounds read**
An issue was discovered in the Packetbeat MySQL protocol parser. Specially crafted network traffic can cause an out-of-bounds read in the parser, leading to a repeatable process panic and a denial of service.

### References

- https://discuss.elastic.co/t/392136 (`vendor-advisory`)

## Affected packages

- `packetbeat` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+packetbeat+in%3Atitle))
  - 7.17.27@master
  - 7.17.27@release-26.05
  - 7.17.27@release-26.11
- `packetbeat7` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+packetbeat7+in%3Atitle))
  - 7.17.27@master
  - 7.17.27@release-26.05
  - 7.17.27@release-26.11

## Affected package maintainers

@basvandijk, @dfithian

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/596631
