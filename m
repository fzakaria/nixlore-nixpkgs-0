From: "MaximilianCF" <MaximilianCF@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] rovium: init at 0.4.0
Date: Sat, 08 Nov 2025 21:20:42 +0000
Message-ID: <459872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459872
X-GitHub-Login: MaximilianCF
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Rovium is an integrated development environment for ROS and robotics development, built on Electron and Eclipse Theia.

This package repackages the official .deb release for use on NixOS.

## Motivation

Adds support for Rovium IDE, a specialized development environment for robotics projects using ROS/ROS2. This fills a gap for robotics developers using NixOS who need a modern, integrated IDE for their workflows.

## Things done

- [x] Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Added myself as maintainer in `maintainers/maintainer-list.nix`
- [x] Tested basic functionality (package builds and runs)
- [x] Fits [CONTRIBUTING guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

## Additional context

- **Homepage:** https://rovium.dev
- **Source:** Official .deb binary release (redistributable)
- **License:** `unfreeRedistributable`
- **Related:** https://github.com/MaximilianCF/rovium-ide-nix

**Note:** This is an unfree package that requires `allowUnfree = true` to install.

## Testing
```bash
# Build the package
nix-build -A rovium

# Run the IDE
./result/bin/rovium
```

Tested successfully on NixOS unstable (x86_64-linux).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/459872
base-commit: 2038db74a28591a33726fe24771f54d6f3e5335d
