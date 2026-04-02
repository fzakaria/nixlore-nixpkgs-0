From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Open WebUI has Broken Access Control in Tool Valves
Date: Thu, 02 Apr 2026 06:38:49 +0000
Message-ID: <505914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505914
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-34222](https://nvd.nist.gov/vuln/detail/CVE-2026-34222)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0937)
- affected package maintainers: cc @drupol, @shivaraj-bh

## Description

Open WebUI is a self-hosted artificial intelligence platform designed to operate entirely offline. Prior to version 0.8.11, there is a broken access control vulnerability in tool values. This issue has been patched in version 0.8.11.

## References

- [https://github.com/open-webui/open-webui/security/advisories/GHSA-7429-hxcv-268m](https://github.com/open-webui/open-webui/security/advisories/GHSA-7429-hxcv-268m) (`x_refsource_CONFIRM`)
- [https://github.com/open-webui/open-webui/releases/tag/v0.8.11](https://github.com/open-webui/open-webui/releases/tag/v0.8.11) (`x_refsource_MISC`)

**7.7 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:C/C:H/I:N/A:N
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)

Affected packages
- `open-webui` (0.8.10@nixos-25.11, 0.8.10@nixos-unstable)

## Additional comment
```
Advisory: https://github.com/open-webui/open-webui/security/advisories/GHSA-7429-hxcv-268m
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/505914
