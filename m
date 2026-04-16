From: "brett" <brett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nmtrust: init at 0.1.0
Date: Thu, 16 Apr 2026 16:08:00 +0000
Message-ID: <510650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510650
X-GitHub-Login: brett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  ## Description

  Declarative network trust management for NixOS. Automatically start and stop
  systemd services based on whether active NetworkManager connections are trusted,
  untrusted, or offline.

  A NixOS-native reimplementation of [nmtrust](https://github.com/pigmonkey/nmtrust)
  by Peter Hogg.

  **Package:** `pkgs.nmtrust` — CLI tool that queries NM via D-Bus, evaluates
  trust state, and activates systemd targets.

  **Module:** `services.nmtrust` — NixOS module with declarative options for
  trusted connections, excluded patterns, policies, and per-unit trust binding.

  ## Things done

  - [x] Built on NixOS
  - [x] Tested with `nix flake check` (19 eval tests, 12 VM integration tests)
  - [x] Tested with 39 end-to-end KVM tests against real NetworkManager
  - [x] `meta.maintainers` set
  - [x] Module registered in `module-list.nix`

  ## Links

  - Upstream: https://github.com/brett/nmtrust-nix
  - Original nmtrust: https://github.com/pigmonkey/nmtrust

---
GitHub: https://github.com/NixOS/nixpkgs/pull/510650
base-commit: fbb0bdba8de2c4a87d8bf86e8c980c9c655faea3
