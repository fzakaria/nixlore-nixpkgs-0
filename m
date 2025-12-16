From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Remove nix fallback paths
Date: Tue, 16 Dec 2025 19:27:15 +0000
Message-ID: <471439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471439
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIUC, the nix fallback paths provided a way for `nixos-rebuild` to bootstrap a new Nix evaluation of Nix in case the new Nix expression for Nix did not evaluate under the current Nix.

While a degree of paranoia around upgrade robustness is of course warranted, I don't believe we have needed this in this decade, and indeed the new `nixos-rebuild` implementation does not implement this functionality.

However `nixos/modules/installer/tools/nix-fallback-paths.nix` remains.
Should it?

cc @edolstra @NixOS/nix-team

---
GitHub: https://github.com/NixOS/nixpkgs/issues/471439
