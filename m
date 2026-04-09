From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Zammad has a server-side template injection leading to RCE via AI Agent
Date: Thu, 09 Apr 2026 07:45:22 +0000
Message-ID: <508232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508232
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-34724](https://nvd.nist.gov/vuln/detail/CVE-2026-34724)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1030)
- affected package maintainers: cc @NetaliDev, @Radvendii

## Description

Zammad is a web based open source helpdesk/customer support system. Prior to 7.0.1, a server-side template injection vulnerability  which leads to RCE via AI Agent exists. Impact is limited to environments where an attacker can control or influence type_enrichment_data (typically high-privilege administrative configuration). This vulnerability is fixed in 7.0.1.

## References

- [https://github.com/zammad/zammad/security/advisories/GHSA-fg9w-jg8f-4j94](https://github.com/zammad/zammad/security/advisories/GHSA-fg9w-jg8f-4j94) (`x_refsource_CONFIRM`)

Affected packages
- `zammad` (6.5.2@nixos-25.11, 7.0.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/508232
