From: "yvnth" <yashupress@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sway: add yvnth as maintainer
Date: Fri, 28 Aug 2026 09:08:57 +0000
Message-ID: <557316.patch.10f610b603bf@nixpkgs.nixlore.dev>
In-Reply-To: <557316@nixpkgs.nixlore.dev>
References: <557316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557316/commits/10f610b603bff9f98b64c935a2acde89babe1f4e
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/wayland/sway.nix    | 2 +-
 pkgs/by-name/sw/sway-unwrapped/package.nix | 5 ++++-
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/wayland/sway.nix b/nixos/modules/programs/wayland/sway.nix
index 14f695e1deab..58a34f695809 100644
--- a/nixos/modules/programs/wayland/sway.nix
+++ b/nixos/modules/programs/wayland/sway.nix
@@ -204,5 +204,5 @@ in
     ]
   );
 
-  meta.maintainers = [ ];
+  meta.maintainers = with lib.maintainers; [ yvnth ];
 }
diff --git a/pkgs/by-name/sw/sway-unwrapped/package.nix b/pkgs/by-name/sw/sway-unwrapped/package.nix
index 3a83dac0c015..482dc5d24269 100644
--- a/pkgs/by-name/sw/sway-unwrapped/package.nix
+++ b/pkgs/by-name/sw/sway-unwrapped/package.nix
@@ -139,7 +139,10 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/swaywm/sway/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux ++ lib.platforms.freebsd;
-    maintainers = with lib.maintainers; [ c6rg0 ];
+    maintainers = with lib.maintainers; [
+      c6rg0
+      yvnth
+    ];
     mainProgram = "sway";
   };
 })
