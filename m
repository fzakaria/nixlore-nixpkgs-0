From: "fliiiix" <hi@l33t.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] colorful, pandoc-plantuml-filter: Add l33tname as maintainer
Date: Mon, 03 Nov 2025 08:24:38 +0000
Message-ID: <458026.patch.9b03dbaae32f@nixpkgs.nixlore.dev>
In-Reply-To: <458026@nixpkgs.nixlore.dev>
References: <458026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458026/commits/9b03dbaae32f3b25be964278f11afabaffd7fc93
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/colorful/default.nix | 5 ++++-
 pkgs/tools/misc/pandoc-plantuml-filter/default.nix   | 5 ++++-
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/colorful/default.nix b/pkgs/development/python-modules/colorful/default.nix
index 41b7b6f3e0a7..b52bf60a72ac 100644
--- a/pkgs/development/python-modules/colorful/default.nix
+++ b/pkgs/development/python-modules/colorful/default.nix
@@ -29,6 +29,9 @@ buildPythonPackage rec {
     homepage = "https://github.com/timofurrer/colorful";
     changelog = "https://github.com/timofurrer/colorful/releases/tag/${src.tag}";
     license = licenses.mit;
-    maintainers = with maintainers; [ kalbasit ];
+    maintainers = with maintainers; [
+      kalbasit
+      l33tname
+    ];
   };
 }
diff --git a/pkgs/tools/misc/pandoc-plantuml-filter/default.nix b/pkgs/tools/misc/pandoc-plantuml-filter/default.nix
index e484a68d852f..194c804fd990 100644
--- a/pkgs/tools/misc/pandoc-plantuml-filter/default.nix
+++ b/pkgs/tools/misc/pandoc-plantuml-filter/default.nix
@@ -28,7 +28,10 @@ buildPythonApplication rec {
     homepage = "https://github.com/timofurrer/pandoc-plantuml-filter";
     description = "Pandoc filter which converts PlantUML code blocks to PlantUML images";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ cmcdragonkai ];
+    maintainers = with lib.maintainers; [
+      cmcdragonkai
+      l33tname
+    ];
     mainProgram = "pandoc-plantuml";
   };
 }
