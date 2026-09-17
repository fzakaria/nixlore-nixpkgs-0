From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Suricata defrag: fragmented encapsulated traffic with fragments can lead to deadlock
Date: Thu, 17 Sep 2026 14:30:01 +0000
Message-ID: <564231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564231
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org//issues/NIXPKGS-2026-2621)

## [CVE-2026-46352](https://nvd.nist.gov/vuln/detail/CVE-2026-46352)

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

**Suricata defrag: fragmented encapsulated traffic with fragments can lead to deadlock**
Suricata is a network Intrusion Detection System, Intrusion Prevention System and Network Security Monitoring engine. Starting in version 8.0.0 and prior to version 8.0.5, Suricata's IP defragmentation code could deadlock when processing fragmented traffic containing an encapsulated tunnel protocol whose payload is itself fragmented. Version 8.0.5 contains a fix. No known workarounds are available.

### References

- [https://github.com/OISF/suricata/security/advisories/GHSA-rc34-46x6-mxxm](https://github.com/OISF/suricata/security/advisories/GHSA-rc34-46x6-mxxm) (`x_refsource_CONFIRM`)
- [https://forum.suricata.io/t/suricata-8-0-5-and-7-0-16-released/6315](https://forum.suricata.io/t/suricata-8-0-5-and-7-0-16-released/6315) (`x_refsource_MISC`)
- [https://redmine.openinfosecfoundation.org/issues/8550](https://redmine.openinfosecfoundation.org/issues/8550) (`x_refsource_MISC`)

### Affected packages

- `suricata` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+suricata+in%3Atitle+-%3E+in%3Atitle))
  - 8.0.3@nixos-26.05
  - 8.0.3@nixos-unstable

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/564231
