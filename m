From: "horizonwiki" <horizonwiki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] fire-cli: init at 0.1.2
Date: Sat, 11 Apr 2026 16:14:40 +0000
Message-ID: <509016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509016
X-GitHub-Login: horizonwiki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## 🔥 Fire CLI v0.1.2

https://github.com/user-attachments/assets/1858600b-bb43-4fa4-bc44-e7a18100c68c

### ☁️ Overview
**Fire CLI** is an ultra-lightweight terminal utility written in Rust that brings a cozy flame animation to your console. Designed with minimalism in mind, it relies only on `libc` and target-specific system APIs (like `winapi` for Windows), ensuring it remains fast and smooth even on resource-constrained hardware.

As the upstream author, I maintain this project closely, frequently pushing updates and optimizations. My goal is to keep the codebase clean and responsive to community feedback.

### ✨ Key Features
* **High Performance:** Efficient rendering engine with minimal CPU overhead.
* **Extensive Customization:** 15+ color schemes, including dynamic rainbow cycling and monochrome ASCII mode.
* **OS-Agnostic:** Designed to work wherever Rust and `libc` are available (Linux, macOS, Windows, BSD).
* **User-Centric:** Instant exit handling (ESC/Ctrl+C) and dynamic binary name detection in help menus.

### 🛠 Technical Note (Maintenance Plan)
* **Cargo.lock:** The current version (0.1.2) lacks a lockfile in the upstream repository, so it is provided locally in this PR and applied via `postPatch`.
* **Future Updates:** Starting from version **0.1.3**, `Cargo.lock` will be migrated directly into the upstream repository. This will allow the Nix expression to be simplified by using `cargoHash` and removing the manual file copy.
* **Maintainership:** I have added myself to `maintainers/maintainer-list.nix` in this commit. I am committed to keeping this package up-to-date and functional.

---

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/509016
base-commit: 89d60fb97d5654e9151f902ddaae95bb610d1460
