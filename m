From: "ghpzin" <ghpzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.terminal-emulators: remove eterm
Date: Wed, 24 Sep 2025 13:35:19 +0000
Message-ID: <445796.patch.fccd7d1db396@nixpkgs.nixlore.dev>
In-Reply-To: <445796@nixpkgs.nixlore.dev>
References: <445796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445796/commits/fccd7d1db396e0963de6767befb701fbe20fb483
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- remove references to `eterm` from nixosTests.
`eterm` package was dropped back in 2023:
https://github.com/NixOS/nixpkgs/commit/2ab03da4fdfebfb5c408a9ca90968e1c06184bd6
---
 nixos/tests/terminal-emulators.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/nixos/tests/terminal-emulators.nix b/nixos/tests/terminal-emulators.nix
index fa8ab05fd5ea..f6c31afad696 100644
--- a/nixos/tests/terminal-emulators.nix
+++ b/nixos/tests/terminal-emulators.nix
@@ -36,10 +36,6 @@ let
 
     darktile.pkg = p: p.darktile;
 
-    eterm.pkg = p: p.eterm;
-    eterm.executable = "Eterm";
-    eterm.pinkValue = "#D40055";
-
     germinal.pkg = p: p.germinal;
 
     ghostty.pkg = p: p.ghostty;
