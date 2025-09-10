From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] scrutiny: remove `jnsgruk` from maintainers
Date: Wed, 10 Sep 2025 13:47:40 +0000
Message-ID: <441778.patch.cfdb1500e3d3@nixpkgs.nixlore.dev>
In-Reply-To: <441778@nixpkgs.nixlore.dev>
References: <441778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441778/commits/cfdb1500e3d300e4af85d9a68a2992b3552fc2a2
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/scrutiny.nix | 2 +-
 nixos/tests/scrutiny.nix                       | 2 +-
 pkgs/by-name/sc/scrutiny-collector/package.nix | 2 +-
 pkgs/by-name/sc/scrutiny/package.nix           | 2 +-
 4 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/monitoring/scrutiny.nix b/nixos/modules/services/monitoring/scrutiny.nix
index 4a99a1041f3e..c4212b4d7bd4 100644
--- a/nixos/modules/services/monitoring/scrutiny.nix
+++ b/nixos/modules/services/monitoring/scrutiny.nix
@@ -274,5 +274,5 @@ in
     })
   ];
 
-  meta.maintainers = [ maintainers.jnsgruk ];
+  meta.maintainers = [ ];
 }
diff --git a/nixos/tests/scrutiny.nix b/nixos/tests/scrutiny.nix
index 17d984f4c1ff..5af787c6d50c 100644
--- a/nixos/tests/scrutiny.nix
+++ b/nixos/tests/scrutiny.nix
@@ -2,7 +2,7 @@
 
 {
   name = "scrutiny";
-  meta.maintainers = with lib.maintainers; [ jnsgruk ];
+  meta.maintainers = with lib.maintainers; [ ];
 
   nodes = {
     machine =
diff --git a/pkgs/by-name/sc/scrutiny-collector/package.nix b/pkgs/by-name/sc/scrutiny-collector/package.nix
index 9d3897fed770..794428303c69 100644
--- a/pkgs/by-name/sc/scrutiny-collector/package.nix
+++ b/pkgs/by-name/sc/scrutiny-collector/package.nix
@@ -49,7 +49,7 @@ buildGoModule rec {
     description = "Hard disk metrics collector for Scrutiny";
     homepage = "https://github.com/AnalogJ/scrutiny";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ jnsgruk ];
+    maintainers = with lib.maintainers; [ ];
     mainProgram = "scrutiny-collector-metrics";
   };
 }
diff --git a/pkgs/by-name/sc/scrutiny/package.nix b/pkgs/by-name/sc/scrutiny/package.nix
index b4c74b546f3c..48063ddb7fdb 100644
--- a/pkgs/by-name/sc/scrutiny/package.nix
+++ b/pkgs/by-name/sc/scrutiny/package.nix
@@ -67,7 +67,7 @@ buildGoModule rec {
     homepage = "https://github.com/AnalogJ/scrutiny";
     changelog = "https://github.com/AnalogJ/scrutiny/releases/tag/v${version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ jnsgruk ];
+    maintainers = with lib.maintainers; [ ];
     mainProgram = "scrutiny";
     platforms = lib.platforms.linux;
   };
