From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: remove prusnak from maintainers for packages i don't use
Date: Mon, 11 Aug 2025 18:23:47 +0000
Message-ID: <432890.patch.6e6efe1dbba0@nixpkgs.nixlore.dev>
In-Reply-To: <432890@nixpkgs.nixlore.dev>
References: <432890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432890/commits/6e6efe1dbba003465879beda2bbc1e8a22490e98
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/faraday/package.nix                    | 5 +----
 pkgs/by-name/li/libsurvive/package.nix                 | 2 +-
 pkgs/by-name/li/lightning-loop/package.nix             | 5 +----
 pkgs/by-name/li/lightning-pool/package.nix             | 5 +----
 pkgs/by-name/mo/monado/package.nix                     | 5 +----
 pkgs/development/compilers/ghc/8.10.7-binary.nix       | 4 +---
 pkgs/servers/monitoring/prometheus/domain-exporter.nix | 1 -
 7 files changed, 6 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/fa/faraday/package.nix b/pkgs/by-name/fa/faraday/package.nix
index cf34ae4dd277..dd7ad765badb 100644
--- a/pkgs/by-name/fa/faraday/package.nix
+++ b/pkgs/by-name/fa/faraday/package.nix
@@ -37,9 +37,6 @@ buildGoModule rec {
     description = "LND Channel Management Tools";
     homepage = "https://github.com/lightninglabs/faraday";
     license = licenses.mit;
-    maintainers = with maintainers; [
-      proofofkeags
-      prusnak
-    ];
+    maintainers = with maintainers; [ proofofkeags ];
   };
 }
diff --git a/pkgs/by-name/li/libsurvive/package.nix b/pkgs/by-name/li/libsurvive/package.nix
index 0e2de3df085d..d9c1ce51ba81 100644
--- a/pkgs/by-name/li/libsurvive/package.nix
+++ b/pkgs/by-name/li/libsurvive/package.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
     description = "Open Source Lighthouse Tracking System";
     homepage = "https://github.com/cntools/libsurvive";
     license = licenses.mit;
-    maintainers = with maintainers; [ prusnak ];
+    maintainers = with maintainers; [ ];
     platforms = platforms.linux;
   };
 }
diff --git a/pkgs/by-name/li/lightning-loop/package.nix b/pkgs/by-name/li/lightning-loop/package.nix
index c5ce2a061b23..df3ad835f178 100644
--- a/pkgs/by-name/li/lightning-loop/package.nix
+++ b/pkgs/by-name/li/lightning-loop/package.nix
@@ -31,9 +31,6 @@ buildGoModule rec {
     description = "Lightning Loop Client";
     homepage = "https://github.com/lightninglabs/loop";
     license = licenses.mit;
-    maintainers = with maintainers; [
-      proofofkeags
-      prusnak
-    ];
+    maintainers = with maintainers; [ proofofkeags ];
   };
 }
diff --git a/pkgs/by-name/li/lightning-pool/package.nix b/pkgs/by-name/li/lightning-pool/package.nix
index af93ba7c1e83..145455a4ea75 100644
--- a/pkgs/by-name/li/lightning-pool/package.nix
+++ b/pkgs/by-name/li/lightning-pool/package.nix
@@ -31,9 +31,6 @@ buildGoModule rec {
     description = "Lightning Pool Client";
     homepage = "https://github.com/lightninglabs/pool";
     license = licenses.mit;
-    maintainers = with maintainers; [
-      proofofkeags
-      prusnak
-    ];
+    maintainers = with maintainers; [ proofofkeags ];
   };
 }
diff --git a/pkgs/by-name/mo/monado/package.nix b/pkgs/by-name/mo/monado/package.nix
index d6d1cfff8c0f..aff6ab89d4c5 100644
--- a/pkgs/by-name/mo/monado/package.nix
+++ b/pkgs/by-name/mo/monado/package.nix
@@ -168,10 +168,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Open source XR runtime";
     homepage = "https://monado.freedesktop.org/";
     license = lib.licenses.boost;
-    maintainers = with lib.maintainers; [
-      Scrumplex
-      prusnak
-    ];
+    maintainers = with lib.maintainers; [ Scrumplex ];
     platforms = lib.platforms.linux;
     mainProgram = "monado-cli";
   };
diff --git a/pkgs/development/compilers/ghc/8.10.7-binary.nix b/pkgs/development/compilers/ghc/8.10.7-binary.nix
index f863573b2d5a..72beccc6ee3b 100644
--- a/pkgs/development/compilers/ghc/8.10.7-binary.nix
+++ b/pkgs/development/compilers/ghc/8.10.7-binary.nix
@@ -540,9 +540,7 @@ stdenv.mkDerivation {
     # long as the evaluator runs on a platform that supports
     # `pkgsMusl`.
     platforms = builtins.attrNames ghcBinDists.${distSetName};
-    maintainers = with lib.maintainers; [
-      prusnak
-    ];
+    maintainers = with lib.maintainers; [ ];
     teams = [ lib.teams.haskell ];
   };
 }
diff --git a/pkgs/servers/monitoring/prometheus/domain-exporter.nix b/pkgs/servers/monitoring/prometheus/domain-exporter.nix
index 3ab4e9795df9..4e796e5852dc 100644
--- a/pkgs/servers/monitoring/prometheus/domain-exporter.nix
+++ b/pkgs/servers/monitoring/prometheus/domain-exporter.nix
@@ -29,7 +29,6 @@ buildGoModule rec {
     license = licenses.mit;
     maintainers = with maintainers; [
       mmilata
-      prusnak
       peterhoeg
       caarlos0
     ];
