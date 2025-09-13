From: "azizsayfiddin" <azizsayfiddin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: doas integration
Date: Sat, 13 Sep 2025 10:28:55 +0000
Message-ID: <442586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442586
X-GitHub-Login: azizsayfiddin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Integrate `doas` as `sudo` or `sudo-rs` are integrated within nix.
For example, there is the `--sudo` option for `nixos-rebuild`, but it doesn't work with doas.
Doas is very minimal, thus has much less attack surface.
source: https://github.com/slicer69/doas
nixpkgs: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/do/doas/package.nix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/442586
