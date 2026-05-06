From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: n8n: Python Task Runner Sandbox Escape
Date: Wed, 06 May 2026 07:48:55 +0000
Message-ID: <517180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517180
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-42234](https://nvd.nist.gov/vuln/detail/CVE-2026-42234)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1391)
- affected package maintainers: cc @wrbbz, @sweenu, @AdrienLemaire, @gepbird

## Description

n8n is an open source workflow automation platform. Prior to versions 1.123.32, 2.17.4, and 2.18.1, an authenticated user with permission to create or modify workflows containing a Python Code Node could escape the sandbox and achieve arbitrary code execution on the task runner container. This issue only affects instances where the Python Task Runner is enabled. This issue has been patched in versions 1.123.32, 2.17.4, and 2.18.1.

## References

- [https://github.com/n8n-io/n8n/security/advisories/GHSA-44v6-jhgm-p3m4](https://github.com/n8n-io/n8n/security/advisories/GHSA-44v6-jhgm-p3m4) (`x_refsource_CONFIRM`)

Affected packages
- `n8n` (1.123.27@nixos-25.11, 2.15.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/517180
