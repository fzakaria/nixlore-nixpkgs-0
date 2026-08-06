From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Why removing GTK themes that work without gtk-engine-murrine
Date: Thu, 06 Aug 2026 14:05:30 +0000
Message-ID: <549887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549887
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After the brilliant idea to remove several GTK themes pkgs because of deprecation of `gtk-engine-murrine` without looking at source and checking that the package needed just to have the dependency removed since the pkg works mainly for GTK3 and GTK4.

Can you please restore those packages by just removing the useless `gtk-engine-murrine`? Please rollback them to master.

The pkgs are (from 26.05):
tokyonight-gtk-theme: https://github.com/NixOS/nixpkgs/blob/nixos-26.05/pkgs/by-name/to/tokyonight-gtk-theme/package.nix
graphite-gtk-theme: https://github.com/NixOS/nixpkgs/blob/nixos-26.05/pkgs/by-name/gr/graphite-gtk-theme/package.nix
sweet: https://github.com/NixOS/nixpkgs/blob/nixos-26.05/pkgs/by-name/sw/sweet/package.nix
matrix-gtk-theme: https://github.com/NixOS/nixpkgs/blob/nixos-26.05/pkgs/by-name/ma/matrix-gtk-theme/package.nix
gruvbox-gtk-theme: https://github.com/NixOS/nixpkgs/blob/nixos-26.05/pkgs/by-name/gr/gruvbox-gtk-theme/package.nix
nightfox-gtk-theme: https://github.com/NixOS/nixpkgs/blob/nixos-26.05/pkgs/by-name/ni/nightfox-gtk-theme/package.nix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/549887
