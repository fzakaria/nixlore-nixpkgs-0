From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GitPython: Path traversal in GitPython reference APIs allows arbitrary file write and delete outside the repository
Date: Sat, 09 May 2026 10:10:46 +0000
Message-ID: <518347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518347
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-44243](https://nvd.nist.gov/vuln/detail/CVE-2026-44243)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1447)
- affected package maintainers: cc @fabaff

## Description

GitPython is a python library used to interact with Git repositories. Prior to version 3.1.48, a vulnerability in GitPython allows attackers who can supply a crafted reference path to an application using GitPython to write, overwrite, move, or delete files outside the repository’s .git directory via insufficient validation of reference paths in reference creation, rename, and delete operations. This issue has been patched in version 3.1.48.

## References

- [https://github.com/gitpython-developers/GitPython/security/advisories/GHSA-7545-fcxq-7j24](https://github.com/gitpython-developers/GitPython/security/advisories/GHSA-7545-fcxq-7j24) (`x_refsource_CONFIRM`, `exploit`)

Affected packages
- `python312Packages.gitpython` (3.1.45@nixos-25.11)
- `python313Packages.gitpython` (3.1.45@nixos-25.11, 3.1.46@nixos-unstable)
- `python314Packages.gitpython` (3.1.46@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/518347
