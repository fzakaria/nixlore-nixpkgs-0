From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vikunja Affected by XSS Via Task Preview
Date: Sun, 15 Feb 2026 15:03:43 +0000
Message-ID: <490698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490698
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-25935](https://nvd.nist.gov/vuln/detail/CVE-2026-25935)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0248)
- affected package maintainers: cc @leona-ya, @kolaente

## Description

Vikunja is a todo-app to organize your life. Prior to 1.1.0, TaskGlanceTooltip.vue temporarily creates a div and sets the innerHtml to the description. Since there is no escaping on either the server or client side, a malicious user can share a project, create a malicious task, and cause an XSS on hover. This vulnerability is fixed in 1.1.0.

Affected packages
- `vikunja` (0.24.6@nixos-25.11, 1.0.0@nixos-unstable)
- `vikunja-desktop` (1.0.0@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/go-vikunja/vikunja/security/advisories/GHSA-m4g2-2q66-vc9v
Upstream patch: https://github.com/go-vikunja/vikunja/commit/dd0b82f00a8c9ded1c19a1e643a197c514be6d37
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/490698
