From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/traefik: plugin support
Date: Mon, 25 Aug 2025 15:48:31 +0000
Message-ID: <436807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436807
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR #436565 has added a Traefik plugin to a NixOS module. The current implementation involves Traefik fetching and managing the plugin at runtime, but we can do better. The "Local Mode" described in https://plugins.traefik.io/install allows us to fetch plugins using Nix, and drop them in the Traefik runtime directory using the NixOS module. 

To avoid stalling this work by forcing tangentially-related improvements to wait for another PR to be merged into `master`, the [`wip-traefik-plugins`](https://github.com/NixOS/nixpkgs/tree/wip-traefik-plugins) branch has been created.

### TODO

- Plugin fetcher: https://github.com/NixOS/nixpkgs/pull/436805
- Module changes: https://github.com/NixOS/nixpkgs/pull/436793
- Plugins: (several)
  - Badger: https://github.com/NixOS/nixpkgs/pull/436769

---
GitHub: https://github.com/NixOS/nixpkgs/issues/436807
