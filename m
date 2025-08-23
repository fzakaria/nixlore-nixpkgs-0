From: "SohamG" <SohamG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/k3s: Expose systemd service settings in module
Date: Sat, 23 Aug 2025 15:47:30 +0000
Message-ID: <436224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436224
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the only way to change these is to manually use lib.mkForce on `systemd.services.k3s.serviceConfig` etc. It would be nice to have this exposed in the options interface.

A more powerful option could probably be to let the user provide set of service options which the module then augments.

@NixOS/k3s 

https://github.com/NixOS/nixpkgs/blob/20075955deac2583bb12f07151c2df830ef346b4/nixos/modules/services/cluster/k3s/default.nix#L889

---
GitHub: https://github.com/NixOS/nixpkgs/issues/436224
