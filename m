From: "wt" <wt@qkzy.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] qingjian: fix package.nix file permissions (644)
Date: Wed, 07 Oct 2026 05:45:24 +0000
Message-ID: <571185.patch.bb5fbaf21310@nixpkgs.nixlore.dev>
In-Reply-To: <571185@nixpkgs.nixlore.dev>
References: <571185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571185/commits/bb5fbaf21310397884faca9dd8868b73fc0416bc
X-GitHub-Login: Aozora-Wings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

by-name package.nix files must not be executable.
---
 pkgs/by-name/fc/fcitx5-qingjian/package.nix | 0
 pkgs/by-name/qi/qingjian-data/package.nix   | 0
 pkgs/by-name/qi/qingjian-server/package.nix | 0
 3 files changed, 0 insertions(+), 0 deletions(-)
 mode change 100755 => 100644 pkgs/by-name/fc/fcitx5-qingjian/package.nix
 mode change 100755 => 100644 pkgs/by-name/qi/qingjian-data/package.nix
 mode change 100755 => 100644 pkgs/by-name/qi/qingjian-server/package.nix

diff --git a/pkgs/by-name/fc/fcitx5-qingjian/package.nix b/pkgs/by-name/fc/fcitx5-qingjian/package.nix
old mode 100755
new mode 100644
diff --git a/pkgs/by-name/qi/qingjian-data/package.nix b/pkgs/by-name/qi/qingjian-data/package.nix
old mode 100755
new mode 100644
diff --git a/pkgs/by-name/qi/qingjian-server/package.nix b/pkgs/by-name/qi/qingjian-server/package.nix
old mode 100755
new mode 100644
