From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: BentoPDF: Stored XSS via Markdown Editor Leading to Persistent File Exfiltration
Date: Sat, 09 May 2026 10:10:44 +0000
Message-ID: <518346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518346
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-41653](https://nvd.nist.gov/vuln/detail/CVE-2026-41653)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1446)
- affected package maintainers: cc @Stunkymonkey, @charludo

## Description

BentoPDF is a client-side PDF toolkit that is self hostable. Prior to version 2.8.3, a cross-site scripting vulnerability was identified in BentoPD. An attacker may be able to execute arbitrary JavaScript in certain circumstances in Markdown to PDF Tool. This issue has been patched in version 2.8.3.

## References

- [https://github.com/alam00000/bentopdf/security/advisories/GHSA-6vh8-4frx-647f](https://github.com/alam00000/bentopdf/security/advisories/GHSA-6vh8-4frx-647f) (`x_refsource_CONFIRM`)
- [https://github.com/alam00000/bentopdf/releases/tag/v2.8.3](https://github.com/alam00000/bentopdf/releases/tag/v2.8.3) (`x_refsource_MISC`)

Affected packages
- `bentopdf` (1.11.2@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/518346
