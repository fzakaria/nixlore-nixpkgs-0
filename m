From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: JavaScript preprocessing memory disclosure
Date: Tue, 06 Oct 2026 13:58:08 +0000
Message-ID: <570886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570886
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2908)

## [CVE-2026-59782](https://tracker.security.nixos.org/suggestions/by-id/48546) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-59782))

**6.9 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:H/UI:N/VC:H/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): High (H)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): High (H)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): None (N)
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

**JavaScript preprocessing memory disclosure**
The JavaScript preprocessing (Duktape) engine on Zabbix server has a vulnerability where a limited administrator is able to read raw heap data potentially resulting in leaked data from other running preprocessors not available to said administrator.

### References

- https://support.zabbix.com/browse/ZBX-28193

## Affected packages

- `zabbix.web` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+zabbix.web+in%3Atitle+-%3E+in%3Atitle))
- `zabbix.agent` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+zabbix.agent+in%3Atitle+-%3E+in%3Atitle))
- `zabbix60.web` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+zabbix60.web+in%3Atitle+-%3E+in%3Atitle))
- `zabbix70.web` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+zabbix70.web+in%3Atitle+-%3E+in%3Atitle))
- `zabbix74.web` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+zabbix74.web+in%3Atitle+-%3E+in%3Atitle))
- `zabbix.agent2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+zabbix.agent2+in%3Atitle+-%3E+in%3Atitle))
- `zabbix.server` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+zabbix.server+in%3Atitle+-%3E+in%3Atitle))
- `zabbix60.agent` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+zabbix60.agent+in%3Atitle+-%3E+in%3Atitle))
- `zabbix70.agent` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+zabbix70.agent+in%3Atitle+-%3E+in%3Atitle))
- `zabbix74.agent` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+zabbix74.agent+in%3Atitle+-%3E+in%3Atitle))
- `zabbix60.agent2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+zabbix60.agent2+in%3Atitle+-%3E+in%3Atitle))
- `zabbix60.server` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+zabbix60.server+in%3Atitle+-%3E+in%3Atitle))
- `zabbix70.agent2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+zabbix70.agent2+in%3Atitle+-%3E+in%3Atitle))
- `zabbix70.server` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+zabbix70.server+in%3Atitle+-%3E+in%3Atitle))
- `zabbix74.agent2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+zabbix74.agent2+in%3Atitle+-%3E+in%3Atitle))
- `zabbix74.server` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+zabbix74.server+in%3Atitle+-%3E+in%3Atitle))
- `zabbix.proxy-mysql` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+zabbix.proxy-mysql+in%3Atitle+-%3E+in%3Atitle))
- `zabbix.proxy-pgsql` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+zabbix.proxy-pgsql+in%3Atitle+-%3E+in%3Atitle))
- `zabbix.proxy-sqlite` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+zabbix.proxy-sqlite+in%3Atitle+-%3E+in%3Atitle))
- `zabbix.server-mysql` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+zabbix.server-mysql+in%3Atitle+-%3E+in%3Atitle))
- `zabbix.server-pgsql` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+zabbix.server-pgsql+in%3Atitle+-%3E+in%3Atitle))
- `zabbix60.proxy-mysql` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+zabbix60.proxy-mysql+in%3Atitle+-%3E+in%3Atitle))
- `zabbix60.proxy-pgsql` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+zabbix60.proxy-pgsql+in%3Atitle+-%3E+in%3Atitle))
- `zabbix70.proxy-mysql` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+zabbix70.proxy-mysql+in%3Atitle+-%3E+in%3Atitle))
- `zabbix70.proxy-pgsql` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+zabbix70.proxy-pgsql+in%3Atitle+-%3E+in%3Atitle))
- `zabbix74.proxy-mysql` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+zabbix74.proxy-mysql+in%3Atitle+-%3E+in%3Atitle))
- `zabbix74.proxy-pgsql` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+zabbix74.proxy-pgsql+in%3Atitle+-%3E+in%3Atitle))
- `zabbix60.proxy-sqlite` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+zabbix60.proxy-sqlite+in%3Atitle+-%3E+in%3Atitle))
- `zabbix60.server-mysql` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+zabbix60.server-mysql+in%3Atitle+-%3E+in%3Atitle))
- `zabbix60.server-pgsql` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+zabbix60.server-pgsql+in%3Atitle+-%3E+in%3Atitle))
- `zabbix70.proxy-sqlite` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+zabbix70.proxy-sqlite+in%3Atitle+-%3E+in%3Atitle))
- `zabbix70.server-mysql` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+zabbix70.server-mysql+in%3Atitle+-%3E+in%3Atitle))
- `zabbix70.server-pgsql` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+zabbix70.server-pgsql+in%3Atitle+-%3E+in%3Atitle))
- `zabbix74.proxy-sqlite` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+zabbix74.proxy-sqlite+in%3Atitle+-%3E+in%3Atitle))
- `zabbix74.server-mysql` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+zabbix74.server-mysql+in%3Atitle+-%3E+in%3Atitle))
- `zabbix74.server-pgsql` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+zabbix74.server-pgsql+in%3Atitle+-%3E+in%3Atitle))

## Affected package maintainers

@PsyanticY, @bstanderline, @aanderse, @mmahut

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/570886
