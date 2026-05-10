From: "William Du" <duwill1412@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add w1lldu
Date: Sun, 10 May 2026 05:08:06 +0000
Message-ID: <518580.patch.a9cdd4a3f954@nixpkgs.nixlore.dev>
In-Reply-To: <518580@nixpkgs.nixlore.dev>
References: <518580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518580/commits/a9cdd4a3f9543f69edcdea9fce620c7d5c8039b2
X-GitHub-Login: w1lldu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix     | 5 +++++
 pkgs/by-name/fu/furmark/package.nix | 5 ++++-
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8d804af54824..1fcc37942711 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -29218,6 +29218,11 @@
     githubId = 115360611;
     name = "Wölfchen";
   };
+  w1lldu = {
+    name = "William Du";
+    github = "w1lldu";
+    githubId = 70287641;
+  };
   waelwindows = {
     email = "waelwindows9922@gmail.com";
     github = "Waelwindows";
diff --git a/pkgs/by-name/fu/furmark/package.nix b/pkgs/by-name/fu/furmark/package.nix
index c4a4f2b18e62..300bc32a693f 100644
--- a/pkgs/by-name/fu/furmark/package.nix
+++ b/pkgs/by-name/fu/furmark/package.nix
@@ -103,7 +103,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.geeks3d.com/furmark/v2/";
     license = lib.licenses.unfree;
     mainProgram = "FurMark_GUI";
-    maintainers = with lib.maintainers; [ surfaceflinger ];
+    maintainers = with lib.maintainers; [
+      surfaceflinger
+      w1lldu
+    ];
     platforms = [
       "aarch64-linux"
       "i686-linux"
