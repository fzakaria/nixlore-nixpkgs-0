From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Flatpak has a complete sandbox escape leading to host file access and code execution in the host context
Date: Wed, 08 Apr 2026 11:44:47 +0000
Message-ID: <507871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507871
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-34078](https://nvd.nist.gov/vuln/detail/CVE-2026-34078)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0954)

## Description

Flatpak is a Linux application sandboxing and distribution framework. Prior to 1.16.4, the Flatpak portal accepts paths in the sandbox-expose options which can be app-controlled symlinks pointing at arbitrary paths. Flatpak run mounts the resolved host path in the sandbox. This gives apps access to all host files and can be used as a primitive to gain code execution in the host context. This vulnerability is fixed in 1.16.4.

## References

- [https://github.com/flatpak/flatpak/security/advisories/GHSA-cc2q-qc34-jprg](https://github.com/flatpak/flatpak/security/advisories/GHSA-cc2q-qc34-jprg) (`x_refsource_CONFIRM`)

Affected packages
- `flatpak` (1.16.2@nixos-25.11, 1.16.3@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/507871
