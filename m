From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Discourse: Group SMTP test endpoint susceptible to SSRF
Date: Wed, 01 Apr 2026 06:30:21 +0000
Message-ID: <505585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505585
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-33185](https://nvd.nist.gov/vuln/detail/CVE-2026-33185)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0905)

## Description

Discourse is an open-source discussion platform. From versions 2026.1.0-latest to before 2026.1.3, 2026.2.0-latest to before 2026.2.2, and 2026.3.0-latest to before 2026.3.0, the group email settings test endpoint could be used to make the server initiate outbound connections to arbitrary hosts and ports. This could allow probing of internal network infrastructure. The endpoint was accessible to non-staff group owners. This issue has been patched in versions 2026.1.3, 2026.2.2, and 2026.3.0.

Affected packages
- `discourse` (2026.1.2@nixos-25.11, 2026.1.2@nixos-unstable)
- `discourseAllPlugins` (2026.1.2@nixos-25.11, 2026.1.2@nixos-unstable)

## Additional comment
```
https://github.com/discourse/discourse/security/advisories/GHSA-5976-77mj-m4h3
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/505585
