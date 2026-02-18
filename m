From: "Salvogiarracca" <Salvogiarracca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] cursor-clip: init at unstable-2026-02-17
Date: Wed, 18 Feb 2026 11:30:34 +0000
Message-ID: <491737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491737
X-GitHub-Login: Salvogiarracca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Description

`cursor-clip` is a GTK4 Wayland clipboard manager with dynamic cursor positioning. It features a Windows 11-style clipboard history interface that appears at the current mouse cursor position, built with Rust, GTK4, Libadwaita, and Wayland Layer Shell.

Upstream: https://github.com/Sirulex/cursor-clip
License: GPL-3.0

# Checklist

- [x] package builds on x86_64-linux
- [x] tested the binary works (daemon starts, overlay appears, clipboard history functional)
- [ ] package builds on aarch64-linux (not tested)

# Notes

- No upstream releases yet, packaging at latest commit
- Wayland-only; requires zwlr_layer_shell_v1 and zwlr_data_control_manager_v1
- GNOME Shell is explicitly not supported upstream (missing required protocols)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/491737
base-commit: c5862a51e21cfd0269fc96a52f530b69f30594a0
