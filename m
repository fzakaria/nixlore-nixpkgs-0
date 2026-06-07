From: "msdone-lwt" <msdone-lwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] any-listen: init at 0.7.1
Date: Sun, 07 Jun 2026 04:15:22 +0000
Message-ID: <529016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529016
X-GitHub-Login: msdone-lwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Adds `any-listen` 0.7.0-beta.28, a cross-platform private music playback service.

Packaging notes:

- builds the desktop app with nixpkgs Electron 40
- disables the upstream automatic updater, since updates are handled by Nixpkgs
- carries a small Linux startup patch so the initial main window is shown reliably

## Things done

- [x] Added a package under `pkgs/by-name`
- [x] Added myself as maintainer
- [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Built on platform(s)
  - [x] x86_64-linux

---
GitHub: https://github.com/NixOS/nixpkgs/pull/529016
base-commit: af06401d08a8ff6dca520ddf4c06cf4f85016ce2
