From: "evanlhatch" <evanlhatch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] octelium: init at 0.27.0
Date: Tue, 17 Feb 2026 23:48:35 +0000
Message-ID: <491553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491553
X-GitHub-Login: evanlhatch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Description of changes

This PR adds `octelium`, a self-hosted unified zero trust secure access platform.

## About

Octelium is a free and open source platform that can operate as a modern VPN, Zero Trust Network Access (ZTNA) platform, API gateway, and more.

This package includes three CLI tools:
- `octelium`: Used by users to connect to clusters and access services
- `octeliumctl`: Used by cluster managers to manage resources
- `octops`: Used to install, upgrade and uninstall clusters

## Things done

- [x] Built on platform(s)
  - [x] x86_64-linux
- [x] Tested using sandboxing
- [x] Tested basic functionality
- [x] Fits CONTRIBUTING.md
- [x] Package name follows naming conventions
- [x] Added myself as maintainer
- [x] Formatted with `nix fmt`

## Package Information

- **Version**: 0.27.0
- **License**: Apache-2.0 (client components), AGPL-3.0 (cluster components, not built here)
- **Platform**: Unix (Linux + macOS)
- **Type**: Go
- **Homepage**: https://github.com/octelium/octelium

## Build verification

```bash
$ nix-build -A octelium
/nix/store/...-octelium-0.27.0

$ ./result/bin/octelium --version
$ ./result/bin/octeliumctl --version
$ ./result/bin/octops --version
# All three binaries work as expected
```

## Additional notes

- Builds only the client components (Apache-2.0 licensed)
- Cluster components (AGPL-3.0) are not included
- Cross-platform (works on Linux and macOS)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/491553
base-commit: 4648a9ff341acaa6cca58a3547b29574543a76d7
