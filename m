From: "ExtraBytez" <ExtraBytez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] cruise: init at 1.1.0
Date: Tue, 07 Oct 2025 03:42:55 +0000
Message-ID: <449342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449342
X-GitHub-Login: ExtraBytez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# cruise: init at 1.1.0

Adds `cruise`, a powerful TUI for managing Docker containers, images, volumes, networks, and more. Built with Go and Bubbletea.

**Homepage:** https://github.com/NucleoFusion/cruise

This package uses the prebuilt binary from the official releases.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested basic functionality of all binary files in `./result/bin/`.
- [x] Fits [CONTRIBUTING.md] and [pkgs/README.md].

## Notes

Currently only supports x86_64-linux (prebuilt binary). Open to converting to `buildGoModule` for multi-platform support if preferred.

My first contribution to a project, open to all criticism!

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/449342
base-commit: 0fe4ceea0dedcec2ef3ef3e89ab6db00ef7dbd7e
