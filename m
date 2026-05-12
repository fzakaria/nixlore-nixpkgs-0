From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove davisrichard437
Date: Tue, 12 May 2026 13:46:08 +0000
Message-ID: <519435.patch.0d277679c031@nixpkgs.nixlore.dev>
In-Reply-To: <519435@nixpkgs.nixlore.dev>
References: <519435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519435/commits/0d277679c03180711bb98e851e1b9fdf587c1cc2
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                   | 6 ------
 pkgs/by-name/fi/fiji/package.nix                  | 2 +-
 pkgs/by-name/gs/gscreenshot/package.nix           | 2 +-
 pkgs/development/python-modules/abjad/default.nix | 2 +-
 pkgs/development/python-modules/uqbar/default.nix | 2 +-
 5 files changed, 4 insertions(+), 10 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 5e3df74bc496..67ef2fff7445 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6328,12 +6328,6 @@
     githubId = 4347318;
     email = "davinci42.cn@gmail.com";
   };
-  davisrichard437 = {
-    email = "davisrichard437@gmail.com";
-    github = "davisrichard437";
-    githubId = 85075437;
-    name = "Richard Davis";
-  };
   davorb = {
     email = "davor@davor.se";
     github = "davorb";
diff --git a/pkgs/by-name/fi/fiji/package.nix b/pkgs/by-name/fi/fiji/package.nix
index 3c47b001a455..7cdcdd32f18b 100644
--- a/pkgs/by-name/fi/fiji/package.nix
+++ b/pkgs/by-name/fi/fiji/package.nix
@@ -96,6 +96,6 @@ stdenv.mkDerivation (finalAttrs: {
       bsd2
       publicDomain
     ];
-    maintainers = with lib.maintainers; [ davisrichard437 ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/gs/gscreenshot/package.nix b/pkgs/by-name/gs/gscreenshot/package.nix
index aa5eb36c3410..30940413216e 100644
--- a/pkgs/by-name/gs/gscreenshot/package.nix
+++ b/pkgs/by-name/gs/gscreenshot/package.nix
@@ -91,6 +91,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     license = lib.licenses.gpl2Only;
     platforms = lib.platforms.linux;
     mainProgram = "gscreenshot";
-    maintainers = [ lib.maintainers.davisrichard437 ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/development/python-modules/abjad/default.nix b/pkgs/development/python-modules/abjad/default.nix
index 2a1d784020b5..06ec77546792 100644
--- a/pkgs/development/python-modules/abjad/default.nix
+++ b/pkgs/development/python-modules/abjad/default.nix
@@ -63,6 +63,6 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     homepage = "https://abjad.github.io/";
     changelog = "https://abjad.github.io/appendices/changes.html";
-    maintainers = [ lib.maintainers.davisrichard437 ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/uqbar/default.nix b/pkgs/development/python-modules/uqbar/default.nix
index b3894cc70cee..f0df9aaed8f2 100644
--- a/pkgs/development/python-modules/uqbar/default.nix
+++ b/pkgs/development/python-modules/uqbar/default.nix
@@ -84,6 +84,6 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/supriya-project/uqbar";
     changelog = "https://github.com/supriya-project/uqbar/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ davisrichard437 ];
+    maintainers = [ ];
   };
 })
