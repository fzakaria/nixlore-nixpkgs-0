From: "cboecking" <cboecking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] http-nu: init at 0.5.0
Date: Wed, 05 Nov 2025 21:26:22 +0000
Message-ID: <458947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458947
X-GitHub-Login: cboecking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Adds http-nu, a tool to serve Nushell closures over HTTP.

## Testing

- [x] Built on x86_64-linux
- [x] Tested `http-nu --version` (returns: http-nu 0.5.0)
- [x] Tested `http-nu --help` (displays usage information)
- [x] Binary executes successfully

## Notes

- Tests are disabled (`doCheck = false`) as they fail in the Nix sandbox due to file system and network access requirements
- This is a new package with no reverse dependencies
- Upstream project: https://github.com/cablehead/http-nu
- License: MIT

---
GitHub: https://github.com/NixOS/nixpkgs/pull/458947
base-commit: 684b4498ea9ca41cfe1df6d047b30d89034b2f11
