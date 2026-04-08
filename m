From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Improper Limitation of a Pathname to a Restricted Directory ('Path Traversal') in goshs
Date: Wed, 08 Apr 2026 12:19:16 +0000
Message-ID: <507892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507892
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-35471](https://nvd.nist.gov/vuln/detail/CVE-2026-35471)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0972)
- affected package maintainers: cc @SEIAROTg, @fabaff, @matthiasbeyer

## Description

goshs is a SimpleHTTPServer written in Go. Prior to 2.0.0-beta.3, tdeleteFile() missing return after path traversal check. This vulnerability is fixed in 2.0.0-beta.3.

## References

- [https://github.com/patrickhener/goshs/security/advisories/GHSA-6qcc-6q27-whp8](https://github.com/patrickhener/goshs/security/advisories/GHSA-6qcc-6q27-whp8) (`x_refsource_CONFIRM`)

Affected packages
- `goshs` (1.1.2@nixos-25.11, 1.1.4@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/507892
